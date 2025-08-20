<?php

use PHPUnit\Framework\TestCase;
use App\Validation;


final class ValidationTest extends TestCase
{
    public function testEscape(): void
    {
        $this->assertSame('&lt;b&gt;X&lt;/b&gt;', Validation::e('<b>X</b>'));
    }


    private function ok(): array
    {
        return [
            'company_name' => 'Firma',
            'contact_person' => 'Jan',
            'email' => 'j@e.pl',
            'phone' => '+48 111-222-333',
            'industry' => 'IT',
            'budget' => '1000-2500',
            'description' => 'Opis',
            'deadline' => '2025-12-01'
        ];
    }


    public function testValid(): void
    {
        $this->assertSame([], Validation::validateInquiry($this->ok()));
    }


    public function testInvalids(): void
    {
        $d = $this->ok();
        $d['email'] = 'x';
        $d['phone'] = 'bad$$';
        $d['deadline'] = '31/12/2025';
        $d['company_name'] = '';
        $d['description'] = '';
        $e = Validation::validateInquiry($d);
        $this->assertArrayHasKey('email', $e);
        $this->assertArrayHasKey('phone', $e);
        $this->assertArrayHasKey('deadline', $e);
        $this->assertArrayHasKey('company_name', $e);
        $this->assertArrayHasKey('description', $e);
    }
}
