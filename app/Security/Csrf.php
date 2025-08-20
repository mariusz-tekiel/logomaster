<?php

namespace App\Security;


final class Csrf
{
    public static function token(): string
    {
        if (empty($_SESSION['csrf'])) {
            $_SESSION['csrf'] = bin2hex(random_bytes(32));
        }
        return $_SESSION['csrf'];
    }
    public static function verify(?string $posted): array
    {
        $valid = isset($_SESSION['csrf']) && $posted && hash_equals($_SESSION['csrf'], $posted);
        return $valid ? [] : ['Nieprawidłowy token formularza. Odśwież stronę i spróbuj ponownie.'];
    }
}
