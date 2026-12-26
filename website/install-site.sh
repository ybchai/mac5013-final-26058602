#!/bin/bash
# Installs the revised website files on a server started from Project-LT.
# Safe to run more than once. It contains no password.
set -e
WEB=/var/www/html

if [ ! -f $WEB/aws-autoloader.php ] || [ ! -f $WEB/query.php ]; then
  echo "NOT READY: the server is still installing. Wait 2 minutes and run this again."
  exit 1
fi

# 1. Where the database is, and which secret holds its login
mkdir -p /etc/esro
cat > /etc/esro/site.json <<'EOF'
{
  "db_host": "countries-db.cn3jjposyw7w.us-east-1.rds.amazonaws.com",
  "db_name": "countries",
  "secret": "rds!db-5cf50544-8c4d-4bf5-918d-a0da2fac495f",
  "region": "us-east-1"
}
EOF

# 2. A private folder for the saved login and saved results
mkdir -p /var/cache/esro/results
chown -R apache:apache /var/cache/esro
chmod 700 /var/cache/esro

# 3. The three changed pages
cat > $WEB/get-parameters.php <<'EOF'
<?php
// Gives the page its database settings: $ep (address), $un, $pw and $db.
//
// The supplied version asked AWS for the address and the login on every page.
// At 60 users AWS refused those requests and the pages failed.
// This version reads the address from a file on the server, and asks
// Secrets Manager for the login only when the saved copy is old or wrong.

const CONFIG_FILE  = '/etc/esro/site.json';           // address, secret name, Region
const LOGIN_FILE   = '/var/cache/esro/login.json';    // saved login, outside the web folder
const LOGIN_MAX_AGE = 3600;                           // seconds: check again every hour

function load_settings($force_new = false)
{
    $config = json_decode(file_get_contents(CONFIG_FILE), true);

    // 1. Use the saved login if there is one and it is less than an hour old.
    $fresh = is_file(LOGIN_FILE) && time() - filemtime(LOGIN_FILE) < LOGIN_MAX_AGE;
    if ($fresh && !$force_new) {
        $login = json_decode(file_get_contents(LOGIN_FILE), true);
    }

    // 2. Otherwise ask Secrets Manager once, and save the answer.
    if (empty($login['password'])) {
        require_once __DIR__ . '/aws-autoloader.php';
        $client = new Aws\SecretsManager\SecretsManagerClient([
            'version' => 'latest',
            'region'  => $config['region'],
        ]);
        $answer = $client->getSecretValue(['SecretId' => $config['secret']]);
        $login  = json_decode($answer['SecretString'], true);
        save_file(LOGIN_FILE, json_encode($login));
        error_log('ESRO login read from Secrets Manager');   // never log the login itself
    }

    return [$config['db_host'], $login['username'], $login['password'], $config['db_name']];
}

// Write to a temporary file and then rename it, so that another visitor
// can never read a half-written file. Only the web server can read it.
function save_file($path, $text)
{
    $temp = $path . '.' . getmypid();
    if (file_put_contents($temp, $text) !== false) {
        chmod($temp, 0600);
        rename($temp, $path);
    }
}
EOF

cat > $WEB/query2.php <<'EOF'
<?php
// Shows the result of one query.
// A result is saved for 10 minutes, so repeated queries do not reach the database.

require 'get-parameters.php';

const RESULT_FOLDER  = '/var/cache/esro/results/';    // outside the web folder
const RESULT_MAX_AGE = 600;                           // seconds: 10 minutes

// Only these five choices are accepted, so a visitor cannot choose a file name.
const PAGES = [
    'Q1' => 'mobile.php',
    'Q2' => 'population.php',
    'Q3' => 'lifeexpectancy.php',
    'Q4' => 'gdp.php',
    'Q5' => 'mortality.php',
];

function run_query($pick, $force_new_login = false)
{
    [$ep, $un, $pw, $db] = load_settings($force_new_login);
    ob_start();                       // collect the page instead of sending it
    try {
        include PAGES[$pick];
        return ob_get_contents();
    } finally {
        ob_end_clean();
    }
}

$pick = $_POST['selection'] ?? '';
$body = '<a href="query.php">Pick another query</a>';

if (isset(PAGES[$pick])) {
    $saved = RESULT_FOLDER . $pick . '.html';

    if (is_file($saved) && time() - filemtime($saved) < RESULT_MAX_AGE) {
        // 1. A recent copy exists: use it.
        $body = file_get_contents($saved);
        header('X-Result-From: saved');
    } else {
        // 2. No recent copy: ask the database, then save the result.
        try {
            try {
                $body = run_query($pick);
            } catch (mysqli_sql_exception $e) {
                if ($e->getCode() !== 1045) {
                    throw $e;
                }
                // 1045 = wrong password. It was probably rotated: get the new one, try once more.
                $body = run_query($pick, true);
            }
            error_log("ESRO database query $pick");   // counted later as evidence for P3
            header('X-Result-From: database');
            if (str_contains($body, '<table')) {
                save_file($saved, $body);
            }
        } catch (Throwable $e) {
            // 3. Something failed. Keep the reason in the log, without any login details.
            error_log('ESRO query failed: ' . get_class($e) . ' code ' . $e->getCode());
            if (is_file($saved)) {
                $body = file_get_contents($saved);        // an older copy is better than nothing
                header('X-Result-From: saved-old');
            } else {
                http_response_code(503);
                $body = '<p>The data is not available right now. Please try again in a minute.</p>';
            }
        }
    }
}
?>
<html>
     <body>
          <?= $body ?>

          <div id="Copyright" class="center">
               <h5>&copy; 2020, Amazon Web Services, Inc. or its Affiliates. All rights reserved.</h5>
          </div>
     </body>
</html>
EOF

cat > $WEB/lifeexpectancy.php <<'EOF'
<a href="query.php">Pick another query</a>

 <?php
        //SQL to get birthrate and life expectancy
        $sql = "select name, birthrate, lifeexpectancy from countrydata_final;";
        $conn = new mysqli($ep, $un, $pw, $db);
        if ($conn->connect_error) {
            error_log('Connection error: ' . $conn->connect_error);
            var_dump('Connection error: ' . $conn->connect_error);
        }
        else {
          $result = $conn->query($sql);
          if ($result->num_rows > 0) {
              //echo "success";
              echo '<table style="width: 100%">';
              echo '<tr>';
              echo '<th style="text-align:left">Country Name</th>';
              echo '<th style="text-align:left">Birth Rate</th>';

              echo '<th style="text-align:left">Life Expectancy</th>';
              echo '</tr>';

              while($row = $result->fetch_assoc()) {
              //echo '<p>';

              echo '<tr>';
              echo '<td>';
              echo $row["name"];
              echo '&nbsp';
              echo '<td>';
              echo $row["birthrate"];
              echo '&nbsp';
              echo '<td>';
              echo $row["lifeexpectancy"];
              echo '&nbsp';
              echo '<br';
              echo '</tr>';
              }
              echo '</table>';
          }
        }
    ?>
EOF

# 4. Check that every page arrived complete
sha256sum -c <<EOF
66af5a7c918f7aed8d7c7601aa3bd8d4375e2670e9fa7b8005069c1aae54c568  $WEB/get-parameters.php
43c7801c70978ace0be047e3e9d3cd544d804667f0c867fe077d13f8ecc6cf0d  $WEB/query2.php
dacd05c278b878ccd452e3fd35c87abc3e2b0f8656cef338bf2adaa49832b509  $WEB/lifeexpectancy.php
EOF
for f in get-parameters query2 lifeexpectancy; do php -l $WEB/$f.php; done
echo "INSTALLED"
