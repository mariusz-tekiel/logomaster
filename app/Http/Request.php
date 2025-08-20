<?php

declare(strict_types=1);

namespace App\Http;

final class Request
{
    public function method(): string
    {
        return $_SERVER['REQUEST_METHOD'] ?? 'GET';
    }

    public function path(): string
    {
        // surowa ścieżka bez query
        $raw = parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH) ?: '/';

        // baza (podkatalog), np. /logomaster/public
        $scriptDir = rtrim(str_replace('\\', '/', dirname($_SERVER['SCRIPT_NAME'] ?? '')), '/');
        if ($scriptDir && $scriptDir !== '/') {
            // usuń prefix podkatalogu, jeśli występuje
            if (strpos($raw, $scriptDir) === 0) {
                $raw = substr($raw, strlen($scriptDir)) ?: '/';
            }
        }

        // normalizacja końcowa
        if ($raw === '') $raw = '/';
        // usuń trailing slash z wyjątkiem samego root
        if (strlen($raw) > 1) {
            $raw = rtrim($raw, '/');
        }
        return $raw;
    }

    public function input(): array
    {
        return $_POST + $_GET;
    }
}
