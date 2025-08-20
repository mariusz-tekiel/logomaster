<?php
// Najpierw spróbuj doładować composera (Dotenv, PHPUnit itd.)
$vendor = __DIR__ . '/../vendor/autoload.php';
if (file_exists($vendor)) {
    require $vendor;
}

// Prosty PSR-4 do App\
spl_autoload_register(function ($class) {
    $prefix = 'App\\';
    $base   = __DIR__ . '/../app/';
    if (strncmp($prefix, $class, strlen($prefix)) !== 0) {
        return;
    }
    $rel  = substr($class, strlen($prefix));
    $file = $base . str_replace('\\', '/', $rel) . '.php';
    if (is_file($file)) {
        require $file;
    }
});
