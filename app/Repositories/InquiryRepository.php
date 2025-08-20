<?php

namespace App\Repositories;


use PDO;


final class InquiryRepository
{
    public function __construct(private PDO $pdo) {}


    public function insert(array $d): int
    {
        $stmt = $this->pdo->prepare(
            "INSERT INTO inquiries (company_name, contact_person, email, phone, industry, budget, description, deadline)
VALUES (?, ?, ?, ?, ?, ?, ?, ?)"
        );
        $stmt->execute([
            $d['company_name'],
            $d['contact_person'],
            $d['email'],
            $d['phone'] ?: null,
            $d['industry'],
            $d['budget'],
            $d['description'],
            $d['deadline'] ?: null
        ]);
        return (int)$this->pdo->lastInsertId();
    }
}
