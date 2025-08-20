<?php

declare(strict_types=1);

use PHPUnit\Framework\TestCase;

final class SmokeRenderTest extends TestCase
{
    public function testHomeRenders(): void
    {
        $_SERVER['REQUEST_METHOD'] = 'GET';
        $_SERVER['REQUEST_URI']    = '/';

        if (session_status() !== PHP_SESSION_ACTIVE) {
            session_start();
        }

        $levelBefore = ob_get_level();
        ob_start();
        require __DIR__ . '/../public/index.php';
        $html = ob_get_clean();

        while (ob_get_level() > $levelBefore) {
            ob_end_clean();
        }

        $this->assertStringContainsString('<section id="contact"', $html);
        $this->assertStringContainsString('Skontaktuj się z nami', $html);
    }
}
