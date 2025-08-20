<?php

namespace App\Mail;


final class PhpMailMailer implements MailerInterface
{
    public function send(string $to, string $subject, string $body, array $headers = []): bool
    {
        $hdr = array_merge([
            'MIME-Version: 1.0',
            'Content-Type: text/plain; charset=UTF-8',
            'From: LogoMaster <no-reply@logomaster.pl>'
        ], $headers);
        $subject = '=?UTF-8?B?' . base64_encode($subject) . '?=';
        return @mail($to, $subject, $body, implode("\r\n", $hdr));
    }
}
