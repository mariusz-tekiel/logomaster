<?php

namespace App\Services;


use App\Validation;
use App\Repositories\InquiryRepository;
use App\Mail\MailerInterface;
use App\Security\Csrf;


final class InquiryService
{
    public function __construct(private InquiryRepository $repo, private MailerInterface $mail) {}


    public function submit(array $input): array
    {
        $errors = array_merge(Csrf::verify($input['_token'] ?? null), Validation::validateInquiry($input));
        if ($errors) return ['ok' => false, 'errors' => $errors];


        $id = $this->repo->insert($input);


        $subject = 'Nowe zgłoszenie - ' . $input['company_name'];
        $body = "Nowe zgłoszenie:\n"
            . "Osoba: {$input['contact_person']}\n"
            . "Firma: {$input['company_name']}\n"
            . "Email: {$input['email']}\n"
            . "Telefon: " . ($input['phone'] ?: '—') . "\n"
            . "Branża: {$input['industry']}\n"
            . "Budżet: {$input['budget']}\n"
            . "Termin: " . ($input['deadline'] ?: '—') . "\n"
            . "Opis:\n{$input['description']}\n";


        $this->mail->send('kontakt@logomaster.pl', $subject, $body, ['Reply-To: ' . $input['email']]);
        return ['ok' => true, 'id' => $id];
    }
}
