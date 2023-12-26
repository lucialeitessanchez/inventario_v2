<?php

namespace App\Controller;

use App\Entity\Bien;
use App\Entity\Movimiento;
use App\Entity\Responsable;
use App\Report\Reportes;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\BinaryFileResponse;
use Symfony\Component\Routing\Annotation\Route;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response; // Agrega la importación
use Symfony\Component\HttpFoundation\ResponseHeaderBag;
use TCPDF;

#[Route('/reporte')]
class ReportesController extends AbstractController
{
    #[Route('/disponibles', name: 'app_reporte_disponibles', methods: ['GET', 'POST'])]
    public function disponibles(Request $request, EntityManagerInterface $entityManager): Response
    {
        $movimientos = $entityManager->getRepository(Movimiento::class)->findBy([
            'tipoMovimientoIdtipoMovimiento' => 2,
            'responsableIdResponsablePlanta' => 2
        ]);

        $bienes = [];

        // Iterar sobre los movimientos para obtener las entidades completas de Bien
        foreach ($movimientos as $movimiento) {
            $bienes[] = $movimiento->getBienIdBien(); // Cambia a getBien()
        }

         // Generar un PDF con los datos actualizados
        $pdf = new TCPDF();
        $pdf->SetMargins(15, 15, 15);
        $pdf->AddPage();

        $pdf = new Reportes('P');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);
        $pdf->Ln(6);

        $pdf->SetFont('helvetica', 'B', 12);
        $pdf->MultiCell(180, 6, "[Reporte disponibles]", 0, 'R', 0, 1, '', '', true);
        $pdf->MultiCell(180, 6, "FECHA: " . date("d/m/Y"), 0, 'R', 0, 1, '', '', true);
        $pdf->Ln(4);
        //tabla
        $pdf->MultiCell(30, 7, "Codigo bien ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(30, 7, "Tipo BI", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(30, 7, "Estado ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(30, 7, "Observacion ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(30, 7, "Descripcion ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->Ln(); // salto de línea
        $pdf->SetFont('helvetica', '', 11);

        foreach ($bienes as $bien) {

            if($bien->getRamaIdRama()->getTipoIdTipo()->getClasificacion() == "BI" ){
            $pdf->MultiCell(30, 7, $bien->getCodigo(), "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(30, 7, $bien->getRamaIdRama()->getTipoIdTipo()->getNombreTipo(), "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(30, 7, $bien->getEstado(), "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(30, 7, $bien->getObservacion(), "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(30, 7, $bien->getDescripcionObservacion(), "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->Ln(); // salto de línea
            // Verificar si se necesita agregar una nueva página
            if ($pdf->GetY() > 250) { // Ajusta el valor 250 según tus necesidades
                $pdf->AddPage();
                // Vuelve a imprimir las celdas de encabezado
                $pdf->SetFont('helvetica', 'B', 12);
                $pdf->MultiCell(30, 7, "Codigo bien ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(30, 7, "Descripcion ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(30, 7, "Estado ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(30, 7, "Observacion ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(30, 7, "Responsable ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->Ln(); // salto de línea
                $pdf->SetFont('helvetica', '', 11);
            }
        }
    }
        



         //terminar 
        $filename = "disponiblesInformatica";
        ob_end_clean();
        $pdf->Output("$filename.pdf", 'I');
        $response = new BinaryFileResponse($filename);
        $response->setContentDisposition(
                ResponseHeaderBag::DISPOSITION_ATTACHMENT,
                $filename
        );
        $response->deleteFileAfterSend(true);

        return $response;

    }
}
