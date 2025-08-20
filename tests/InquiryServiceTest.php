<?php

use PHPUnit\Framework\TestCase;
use App\Services\InquiryService;
use App\Repositories\InquiryRepository;
use App\Mail\MailerInterface;


final class FakeMailer implements MailerInterface
{
    public array $sent = [];
    public function send(string $to, string $sub, string $body, array $h = []): bool
    {
        $this->sent[] = compact('to', 'sub', 'body', 'h');
        return true;
    }
}


final class InquiryServiceTest extends TestCase
{
    private PDO $pdo;
    private InquiryService $svc;
    private FakeMailer $mail;


    protected function setUp(): void
    {
        $this->pdo = new PDO('sqlite::memory:');
        $this->pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        $this->pdo->exec("CREATE TABLE inquiries (
id INTEGER PRIMARY KEY AUTOINCREMENT,
company_name TEXT NOT NULL,
contact_person TEXT NOT NULL,
email TEXT NOT NULL,
phone TEXT NULL,
industry TEXT NOT NULL,
budget TEXT NOT NULL,
description TEXT NOT NULL,
deadline TEXT NULL
)");
        $repo = new InquiryRepository($this->pdo);
        $this->mail = new FakeMailer();
        $this->svc = new InquiryService($repo, $this->mail);
        // seed CSRF
        if (session_status() !== PHP_SESSION_ACTIVE) session_start();
        $_SESSION['csrf'] = 'token123';
    }


    public function testSubmitOk(): void
    {
        $res = $this->svc->submit([
            '_token' => 'token123',
            'company_name' => 'A',
            'contact_person' => 'B',
            'email' => 'a@b.com',
            'phone' => '',
            'industry' => 'IT',
            'budget' => '1000-2500',
            'description' => 'opis',
            'deadline' => ''
        ]);
        $this->assertTrue($res['ok']);
        $count = (int)$this->pdo->query('SELECT COUNT(*) FROM inquiries')->fetchColumn();
        $this->assertSame(1, $count);
        $this->assertNotEmpty($this->mail->sent);
    }


    public function testSubmitCsrfFail(): void
    {
        $res = $this->svc->submit([
            '_token' => 'bad',
            'company_name' => 'A',
            'contact_person' => 'B',
            'email' => 'a@b.com',
            'industry' => 'IT',
            'budget' => '1000-2500',
            'description' => 'opis'
        ]);
        $this->assertFalse($res['ok']);
    }
}
