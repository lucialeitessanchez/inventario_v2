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
      
        //$image_file = 'img/logo_migyd.png'; <img src="//www.santafe.gob.ar/assets/standard/images/marca-footer.png" alt="Santa Fe" style="margin-bottom:10px;">
        $image_file = 'http://www.santafe.gob.ar/assets/standard/images/marca-footer.png';

      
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
