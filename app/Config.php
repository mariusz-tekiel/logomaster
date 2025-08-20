<?php

namespace App;


use Dotenv\Dotenv;


final class Config
{
    public static function load(string $root): void
    {
        if (is_file($root . '/.env')) {
            $dotenv = Dotenv::createImmutable($root);
            $dotenv->safeLoad();
        }
        mb_internal_encoding('UTF-8');
        date_default_timezone_set('Europe/Warsaw');
        if (session_status() !== PHP_SESSION_ACTIVE) {
            session_start();
        }
    }


    public static function env(string $key, ?string $default = null): ?string
    {
        return $_ENV[$key] ?? $_SERVER[$key] ?? $default;
    }
}
