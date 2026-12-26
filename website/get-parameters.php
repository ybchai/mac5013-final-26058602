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
