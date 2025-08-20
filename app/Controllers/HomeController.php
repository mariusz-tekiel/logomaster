<?php

namespace App\Controllers;


use App\Security\Csrf;


final class HomeController
{
    public function index(): void
    {
        $csrf = Csrf::token();
        $success = $_GET['sent'] ?? null;
        $errors = $_SESSION['_flash_errors'] ?? [];
        $old = $_SESSION['_flash_old'] ?? [];
        unset($_SESSION['_flash_errors'], $_SESSION['_flash_old']);
        require __DIR__ . '/../../views/home.php';
    }
}
