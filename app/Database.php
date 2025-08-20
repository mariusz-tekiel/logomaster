<?php

namespace App;


use PDO;
use PDOException;


final class Database
{
    private PDO $pdo;
    public function __construct(?string $dsn = null, ?string $user = null, ?string $pass = null)
    {
        $dsn = $dsn ?? Config::env('DB_DSN', 'mysql:host=127.0.0.1;dbname=logomaster_db;charset=utf8mb4');
        $user = $user ?? Config::env('DB_USER', 'root');
        $pass = $pass ?? Config::env('DB_PASS', '');
        $this->pdo = new PDO($dsn, $user, $pass, [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        ]);
    }
    public function pdo(): PDO
    {
        return $this->pdo;
    }
}
