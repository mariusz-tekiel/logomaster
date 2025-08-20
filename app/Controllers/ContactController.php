<?php

namespace App\Controllers;


use App\Database;
use App\Repositories\InquiryRepository;
use App\Services\InquiryService;
use App\Mail\PhpMailMailer;
use App\Http\Response;
use App\Http\Request;


final class ContactController
{
    public function submit(Request $req): void
    {
        $db = new Database();
        $repo = new InquiryRepository($db->pdo());
        $svc = new InquiryService($repo, new PhpMailMailer());


        $input = $req->input();
        $res = $svc->submit($input);
        if ($res['ok']) {
            Response::redirect('/?sent=1#contact');
        } else {
            $_SESSION['_flash_errors'] = $res['errors'];
            $_SESSION['_flash_old'] = $input;
            Response::redirect('/#contact');
        }
    }
}
