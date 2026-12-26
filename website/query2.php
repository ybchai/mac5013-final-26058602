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
