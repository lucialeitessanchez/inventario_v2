<?php

namespace App\Report;

class Reportes extends \TCPDF {

    public function __construct($orientation = 'P', $unit = 'mm', $format = 'A4', $unicode = true, $encoding = 'UTF-8', $diskcache = false, $pdfa = false) {

        parent::__construct($orientation, $unit, $format, $unicode, $encoding, $diskcache, $pdfa);


// activa o desactiva encabezado de página
        $this->SetPrintHeader(true);

// activa o desactiva el pie de página
        $this->SetPrintFooter(true);

        $this->SetFont('times', '', 10);
        $this->setPageOrientation($orientation);

// set default header data

        $this->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE . ' 001', PDF_HEADER_STRING, array(0, 64, 255), array(0, 64, 128));
        $this->setFooterData(array(0, 64, 0), array(0, 64, 128));

// set header and footer fonts
        $this->setHeaderFont(Array(PDF_FONT_NAME_MAIN, '', PDF_FONT_SIZE_MAIN));
        $this->setFooterFont(Array(PDF_FONT_NAME_DATA, '', PDF_FONT_SIZE_DATA));

// set default monospaced font
        $this->SetDefaultMonospacedFont(PDF_FONT_MONOSPACED);

// set margins
        $this->SetMargins(PDF_MARGIN_LEFT, 28, PDF_MARGIN_RIGHT);
        $this->SetHeaderMargin(PDF_MARGIN_HEADER);
        $this->SetFooterMargin(PDF_MARGIN_FOOTER);

// set auto page breaks
        $this->SetAutoPageBreak(TRUE, 15);

// set image scale factor
        $this->setImageScale(PDF_IMAGE_SCALE_RATIO);

        $this->AddPage();
    }

// ----------------------------------------    
// -- Page header
    public function Header() {
// -- Logo
      
        //$image_file = 'img/logo_migyd.png';
        $image_file = 'img/gob-santafe.png';
      
        $this->Image($image_file, 15, 15,'', 10, 'PNG', '', 'T', true, 300, '', false, false, 0, false, false, false);

    }

// ----------------------------------------
// Page footer
    public function Footer() {
// Position at 15 mm from bottom
        $this->SetY(-15);
// Set font
        $this->SetFont('helvetica', 'I', 8);
// Page number, fecha generacion
        $fechaGen = new \Datetime("now");
 
        $this->Cell(80, 15, 'Fecha generación: ' . $fechaGen->format('d-m-Y H:i:s'), 0, false, 'L', 0, '', 0, false, 'T', 'M');
        $this->Cell(110, 15, 'Página ' . $this->getAliasNumPage() . '/' . $this->getAliasNbPages(), 0, false, 'R', 0, '', 0, false, 'T', 'M');
    }

// ---------------------------------------- 
  /*  public function printReport_EvaluarSecretario($arr_imprimir) {

        if (count($arr_imprimir) > 0) {

            $this->SetFont('helvetica', 'B', 10);
            $this->MultiCell(180, 6, "BUENAS PRÁCTICAS SOCIALES", 0, '', 0, 1, '', '', true);
            $this->Ln(1);
            $this->Ln(1);

            $this->MultiCell(180, 6, "Solicitudes para ser evaluadas por el Secretario", 0, '', 0, 1, '', '', true);
            $this->Ln(1.5);

            $this->SetFont('helvetica', '', 8);
            $this->MultiCell(10, 8, "Nro Acto", 1, 'LBR', 0, 0, '', '', true, '', 'B');

            //$this->MultiCell(20, 5, "NRO EXPEDIENTE", 1, '', 0, 0, '', '', true);
            $this->MultiCell(70, 8, "Institución", 1, 'C', 0, 0, '', '', true);
            $this->MultiCell(35, 8, "Localidad", 1, 'C', 0, 0, '', '', true);
            $this->MultiCell(35, 8, "Departamento", 1, 'C', 0, 0, '', '', true);
            $this->MultiCell(17, 8, "$ Solicitado", 1, 'C', 0, 0, '', '', true);
            //$this->MultiCell(30, 8, "Componente", 1, 'C', 0, 0, '', '', true);
            $this->MultiCell(40, 8, "Referente", 1, 'C', 0, 0, '', '', true);
            $this->MultiCell(30, 8, "Estado", 1, 'C', 0, 0, '', '', true);
            $this->MultiCell(18, 8, "Fecha ingreso", 1, 'C', 0, 0, '', '', true);
            $this->MultiCell(20, 8, "Respuesta", 1, 'C', 0, 1, '', '', true);

            $this->SetFont('helvetica', '', 8);
            for ($i = 0; $i < count($arr_imprimir); $i++) {
                $this->MultiCell(10, 17, $arr_imprimir[$i]['nroacto'], 1, 'R', 0, 0, '', '', true);
                $this->MultiCell(70, 17, $arr_imprimir[$i]['institucion'], 1, '', 0, 0, '', '', true);
                $this->MultiCell(35, 8, $arr_imprimir[$i]['localidad'], 1, '', 0, 0, '', '', true);
                $this->MultiCell(35, 8, $arr_imprimir[$i]['departamento'], 1, '', 0, 0, '', '', true);
                $this->MultiCell(17, 8, $arr_imprimir[$i]['montosolicitado'], 1, '', 0, 0, '', '', true);
                $this->MultiCell(40, 8, $arr_imprimir[$i]['referente'], 1, '', 0, 0, '', '', true);
                $this->MultiCell(30, 8, $arr_imprimir[$i]['estado_actual'], 1, '', 0, 0, '', '', true);
                $this->MultiCell(18, 8, $arr_imprimir[$i]['fechacarga'], 1, 'C', 0, 0, '', '', true);
                $this->MultiCell(20, 8, "", 1, '', 0, 1, '', '', true);

                $this->MultiCell(80, 9, "", 0, '', 0, 0, '', '', true);

                $this->MultiCell(195, 9, "COMPONENTE " . $arr_imprimir[$i]['componente'][0] . ": " . $arr_imprimir[$i]['detalle_componente'], 1, '', 0, 1, '', '', true);
            }
        }
    }
*/
        // ---------------------------------------- 
    // ----------------------------------------
// Page footer
    public function FooterMultipleAsignacion() {
// Position at 15 mm from bottom
        $this->SetY(-15);
// Set font
        $this->SetFont('helvetica', 'I', 8);
// Page number, fecha generacion
        $fechaGen = new \Datetime("now");
  
        
        $this->Cell(80, 15, 'Fecha generación: ' . $fechaGen->format('d-m-Y H:i:s'), 0, false, 'L', 0, '', 0, false, 'T', 'M');
        $this->Cell(110, 15, 'Página ' . $this->getAliasNumPage() . '/' . $this->getAliasNbPages(), 0, false, 'R', 0, '', 0, false, 'T', 'M');
    }

// ---------------------------------------- 
}
