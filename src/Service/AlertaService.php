<?php
namespace App\Service;

class AlertaService
{
    private MailerService $mailerService;

    public function __construct(MailerService $mailerService)
    {
        $this->mailerService = $mailerService;
    }

    public function enviarAlertaStockBajo(string $nombreProducto, int $stockActual): void
    {
        $subject = 'Alerta de Stock Bajo';

        $message = sprintf(
            'El producto %s tiene stock bajo. Stock actual: %d',
            $nombreProducto,
            $stockActual
        );

        $this->mailerService->enviar(
            'admin@tusistema.com',
            $subject,
            $message
        );
    }
}