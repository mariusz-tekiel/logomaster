<?php

declare(strict_types=1);

// === 0) Ustal root projektu niezależnie od środowiska
define('BASE_PATH', realpath(__DIR__ . '/..') ?: dirname(__DIR__));

// === 1) Composer autoload (jeśli jest)
$composer = BASE_PATH . '/vendor/autoload.php';
if (is_file($composer)) {
    require $composer;
}

// === 2) Awaryjny PSR-4 autoloader dla App\ (gdyby Composer nie zadziałał)
if (!class_exists(\App\Http\Router::class)) {
    spl_autoload_register(function (string $class): void {
        $prefix  = 'App\\';
        $baseDir = BASE_PATH . '/app/';
        if (strncmp($class, $prefix, strlen($prefix)) !== 0) {
            return;
        }
        $relative = substr($class, strlen($prefix));
        $file = $baseDir . str_replace('\\', '/', $relative) . '.php';
        if (is_file($file)) {
            require $file;
        }
    });

    // ostatni bezpiecznik: wczytaj ręcznie 3 pliki HTTP, jeśli nadal brak klasy
    if (!class_exists(\App\Http\Router::class)) {
        $maybe = BASE_PATH . '/app/Http/Router.php';
        if (is_file($maybe)) require $maybe;
    }
    if (!class_exists(\App\Http\Request::class)) {
        $maybe = BASE_PATH . '/app/Http/Request.php';
        if (is_file($maybe)) require $maybe;
    }
    if (!class_exists(\App\Http\Response::class)) {
        $maybe = BASE_PATH . '/app/Http/Response.php';
        if (is_file($maybe)) require $maybe;
    }
}

// === 3) Teraz dopiero importujemy nazwy
use App\Config;
use App\Http\{Router, Request};
use App\Controllers\{HomeController, ContactController};

// === 4) Inicjalizacja środowiska / sesji / timezone
if (!class_exists(\App\Config::class)) {
    // awaryjnie dograj Config, gdyby autoload jeszcze nie widział
    $cfg = BASE_PATH . '/app/Config.php';
    if (is_file($cfg)) require $cfg;
}
Config::load(BASE_PATH);

// === 5) Routing
$router  = new Router();
$home    = new HomeController();
$contact = new ContactController();

// GET /
$router->get('/', fn() => $home->index());
// POST /contact
$router->post('/contact', fn(Request $r) => $contact->submit($r));

// Dispatch
$router->dispatch(new Request());
