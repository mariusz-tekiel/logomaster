<?php

namespace App;


final class Validation
{
    public static function e(?string $v): string
    {
        return htmlspecialchars((string)$v, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
    }


    public static function validateInquiry(array $data): array
    {
        $err = [];
        $company = trim($data['company_name'] ?? '');
        $contact = trim($data['contact_person'] ?? '');
        $email = trim($data['email'] ?? '');
        $phone = trim($data['phone'] ?? '');
        $industry = trim($data['industry'] ?? '');
        $budget = trim($data['budget'] ?? '');
        $desc = trim($data['description'] ?? '');
        $deadline = trim($data['deadline'] ?? '');


        if ($company === '') $err['company_name'] = 'Nazwa firmy jest wymagana.';
        if ($contact === '') $err['contact_person'] = 'Imię i nazwisko są wymagane.';
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) $err['email'] = 'Podaj prawidłowy adres e-mail.';
        if ($industry === '') $err['industry'] = 'Wybierz branżę.';
        if ($budget === '') $err['budget'] = 'Wybierz zakres budżetu.';
        if ($desc === '') $err['description'] = 'Opis projektu jest wymagany.';
        if ($phone !== '' && !preg_match('/^[0-9+\s-]{5,20}$/', $phone)) $err['phone'] = 'Telefon ma nieprawidłowy format.';
        if ($deadline !== '' && !preg_match('/^\d{4}-\d{2}-\d{2}$/', $deadline)) $err['deadline'] = 'Data ma nieprawidłowy format (RRRR-MM-DD).';
        return $err;
    }
}
