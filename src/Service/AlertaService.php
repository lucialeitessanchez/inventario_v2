<?php
namespace App\Service;

use Symfony\Component\Mailer\MailerInterface;
use Symfony\Component\Mime\Email;

class AlertaService
{
    private MailerService $mailerService;

    public function __construct(  private MailerInterface $mailer)
    {
        
    }

    public function enviarAlertaStockBajo(string $nombreProducto, int $stockActual): void
    {
        $subject = 'Alerta de Stock Bajo';

        $email = (new Email())
        ->from('informatica.migyd@santafe.gov.ar')
                ->to('lucialeitessanchez@gmail.com')
                ->subject($subject)
                ->text("El producto $nombreProducto tiene stock bajo. Stock actual: $stockActual");

                $this->mailer->send($email);
    }
}