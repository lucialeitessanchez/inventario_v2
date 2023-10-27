<?php

namespace App\Controller;

use App\Entity\Movimiento;
use App\Entity\Bien;
use App\Entity\Rama;
use App\Entity\Tipo;
use App\Entity\Oficina;
use App\Entity\Ubicacion;
use App\Entity\CeseMovimiento;
use App\Service\ObtenerDatosBien;
use App\Report\Reportes;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\Routing\Annotation\Route;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\HttpFoundation\JsonResponse;

#[Route(path: '/movimiento')]
class MovimientoController extends AbstractController {

    #[Route('/', name: 'app_index_movimiento', methods: ['GET'])]
    public function index(EntityManagerInterface $entityManager): Response {

        $user = $this->getUser();
        $oficina = $user->getOficina();

        $movimientos = $entityManager
                ->getRepository(Movimiento::class)
                ->findBy(array(), array('bienIdBien' => 'DESC'));
        // $idUbicacion=$movimientos->getUbicacionIdUbicacion();

        $ubicaciones = $entityManager->getRepository(Ubicacion::class)->findAll();
        if ($oficina == "Sectorial Informática" || $oficina == "Sectorial Informática - Anexo") { // si es de informatica que nos muestre todo
            return $this->render('movimiento/index.html.twig', [
                        'movimientos' => $movimientos,
                        'ubicaciones' => $ubicaciones,
            ]);
        } else {
            $tipos = $entityManager->getRepository(Tipo::class)->findAll();
            foreach ($movimientos as $movimiento) {
                $bien = $entityManager->getRepository(Bien::class)->find($movimiento->getBienIdBien());

                $tipoBien = $bien->getRamaIdRama();
                foreach ($tipos as $tipo) { //si el tipo de bien no es BI lo agrega al listado
                    if (($tipoBien->getTipoIdTipo())->getIdTipo() == $tipo->getIdTipo() and ($tipo->getClasificacion() != "BI")) {
                        $movimientosVarios[] = $movimiento;
                    }
                }
            }
            return $this->render('movimiento/index.html.twig', [
                        'movimientos' => $movimientosVarios,
                        'ubicaciones' => $ubicaciones,
            ]);
        }
    }

    /*
      //-------------------------------------------------------------
      #[Route('/reimprimir/{idMovimiento}', name: 'app_reimprimir_comprobante', methods: ['GET'], requirements: ['idMovimiento' => '\d+'])]
      public function reimprimir(Request $request, $idMovimiento, EntityManagerInterface $entityManager): Response {



      }
     */

// -------------------------------------------------------------------    
    #[Route('/buscabien_all', name: 'app_busca_bien_all', methods: ['GET'])]
    public function buscaBienAll(Request $request, EntityManagerInterface $entityManager): Response {

        //$bienDatos = $entityManager->getRepository(Bien::class)->find($idBien);
        $bienDatos = $entityManager->getRepository(Bien::class)->findAll();
        if (isset($bienDatos)) {
            $n = 0;
            foreach ($bienDatos as $value) {
                $dato[$n] = $value->getCodigo();
                $n++;
            }
        }
        return new JsonResponse($dato);
    }

    // -------------------------------------------------------------------    
    #[Route('/buscabien/{idBien}', name: 'app_busca_bien_movimientos', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function buscaBien(Request $request, $idBien, EntityManagerInterface $entityManager): Response {

        $bienDatos = $entityManager->getRepository(Bien::class)->find($idBien);
        if (isset($bienDatos)) {
            if ($bienDatos->getRamaIdRama()) {

                $rama = $entityManager->getRepository(Rama::class)->find($bienDatos->getRamaIdRama());
                $rama_desc = $rama->getRama();

                $tipo = $entityManager->getRepository(Tipo::class)->find($rama->getTipoIdTipo());
                $tipo_desc = $tipo->getNombreTipo();
            }
            //historicos movimientos del bien
            $movimiento_hist = $entityManager->getRepository(Movimiento::class)->findBy(array('bienIdBien' => $bienDatos->getIdBien()));
            if ($movimiento_hist) {
                $n = 0;
                foreach ($movimiento_hist as $un_mov) {
                    $mov = $entityManager->getRepository(Movimiento::class)->find($un_mov->getIdMovimiento());
                    $respoPlantaH = "";
                    $respoFuncH = "";
                    // $respoPlantaH = $un_mov->getResponsableIdResponsablePlanta();
                    if ($mov->getResponsableIdResponsablePlanta())
                        $respoPlantaH = $mov->getResponsableIdResponsablePlanta()->getNombre();
                    if ($mov->getResponsableIdResponsableFunc())
                        $respoFuncH = $mov->getResponsableIdResponsableFunc()->getNombre();
                    $tipo_movimiento = $un_mov->getTipoMovimientoIdtipoMovimiento();
                    //$idOficina=$movimiento->getOficinaIdOficina();
                    $oficina = $entityManager->getRepository(Oficina::class)->find($un_mov->getOficinaIdOficina());
                    $ubicacion = $entityManager->getRepository(Ubicacion::class)->find($oficina->getUbicacionIdUbicacion());
                    $ubicacion_text = $ubicacion->getCalle() . " " . $ubicacion->getNro();

                    $historico[$n]['fechamov'] = $un_mov->getFechaMovimiento()->format("d-m-y");
                    $historico[$n]['tipomovimiento'] = $tipo_movimiento->getMovimiento();
                    $historico[$n]['idmovimiento'] = $un_mov->getIdMovimiento();
                    $historico[$n]['respoplanta'] = $respoPlantaH;
                    $historico[$n]['respofunc'] = $respoFuncH;
                    $historico[$n]['oficina'] = $oficina->getNombreOficina();
                    $historico[$n]['ubicacion'] = $ubicacion_text;

                    $n++;
                    unset($mov);
                }
            }
            //ultimo movimiento del bien
            if ($bienDatos->getUltimoIdMovimiento()) {
                $movimiento = $entityManager->getRepository(Movimiento::class)->find($bienDatos->getUltimoIdMovimiento());
                $respoPlanta = $movimiento->getResponsableIdResponsablePlanta();
                $respoFunc = $movimiento->getResponsableIdResponsableFunc();
                $tipo_movimiento = $movimiento->getTipoMovimientoIdtipoMovimiento();
                //$idOficina=$movimiento->getOficinaIdOficina();
                $oficina = $entityManager->getRepository(Oficina::class)->find($movimiento->getOficinaIdOficina());
                $ubicacion = $entityManager->getRepository(Ubicacion::class)->find($oficina->getUbicacionIdUbicacion());
                $ubicacion_text = $ubicacion->getCalle() . " " . $ubicacion->getNro();
            }

            $dato['tipo'] = $tipo_desc;
            $dato['rama'] = $rama_desc;
            $dato['marca'] = $bienDatos->getMarca();
            $dato['modelo'] = $bienDatos->getModelo();
            $dato['color'] = $bienDatos->getColor();
            $dato['nro_serie'] = $bienDatos->getNroSerie();
            $dato['nro_imei'] = $bienDatos->getNroImei();
            $dato['nro_sari'] = $bienDatos->getNroSari();
            $dato['estado'] = $bienDatos->getEstado();
            $dato['descripcion_observacion'] = $bienDatos->getDescripcionObservacion();
            $dato['historico'] = $historico;

            if ($movimiento->getidMovimiento()) {
                $dato['ult_mov']['idtipomovimiento'] = $tipo_movimiento->getIdtipoMovimiento();
                $dato['ult_mov']['tipomovimiento'] = $tipo_movimiento->getMovimiento();
                $dato['ult_mov']['idrespoplanta'] = $respoPlanta->getIdResponsable();
                $dato['ult_mov']['respoplanta'] = $respoPlanta->getNombre();
                $dato['ult_mov']['idrespofunc'] = $respoFunc->getIdResponsable();
                $dato['ult_mov']['respofunc'] = $respoFunc->getNombre();
                $dato['ult_mov']['idoficina'] = $oficina->getIdOficina();
                $dato['ult_mov']['oficina'] = $oficina->getNombreOficina();
                $dato['ult_mov']['ubicacion'] = $ubicacion_text;
                $dato['ult_mov']['fecha_movimiento'] = $movimiento->getFechaMovimiento()->format("d-m-Y");
            }
        }
        return new JsonResponse($dato);
    }

// -------------------------------------------------------------------   
    //----------------------------------------------------------------------------------------------------------
    #[Route('/pdfCeseMovimiento/{idBien}/{idMovimiento}', name: 'app_pdf_cese', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function pdfCeseMovimiento(Request $request, $idBien, $idMovimiento, EntityManagerInterface $entityManager): Response {
        //public function pdfAsignacion(Request $request,int $idBien,EntityManagerInterface $entityManager) {
        //obterner datos del bien
        //  $bien=getDatosBien($idBien);
        //$bienDatos = $entityManager->getRepository(Bien::class)->find($idBien);

        $cese = $entityManager->getRepository(CeseMovimiento::class)->findOneBy(array('movimientoIdMovimiento' => $idMovimiento));

        $responsableLastF = $cese->getMovimientoIdMovimientoCese()->getResponsableIdResponsableFunc();
        $responsableLastP = $cese->getMovimientoIdMovimientoCese()->getResponsableIdResponsablePlanta();

        $respoFunc = $cese->getMovimientoIdMovimientoNew()->getResponsableIdResponsableFunc();
        $respoPlanta = $cese->getMovimientoIdMovimientoNew()->getResponsableIdResponsablePlanta();

        $cambiaPlanta = 0;
        $cambiaFuncionario = 0;
        $cambianLos2 = 0;

        if ($responsableLastF == $respoFunc && $responsableLastP != $respoPlanta) { //si el responsable anterior funcionario es igual al que cargo en la asignacion el cese es del resp
            $respCesePlanta = $responsableLastP;
            $respoFunc = $responsableLastF;
            $cambiaPlanta = 1;
        }
        if ($responsableLastF != $respoFunc && $responsableLastP == $respoPlanta) {
            $respCeseFunc = $responsableLastF;
            $respCesePlanta = $responsableLastP;
            $cambiaFuncionario = 1;
        }
        if ($responsableLastF != $respoFunc && $responsableLastP != $respoPlanta) {
            $respCesePlanta = $responsableLastP;
            $respCeseFunc = $responsableLastF;
            $cambianLos2 = 1;
        }



        /*    echo $responsableLastF."<br>";
          echo $responsableLastP."<br>";
          echo $respoFunc." ".$respoPlanta ."<br>";
          echo $cambiaPlanta;
          die(); */
        $datosBien = new ObtenerDatosBien($entityManager);

        $arr_datos_bien = $datosBien->getDatosBien($idBien, $idMovimiento);
        $bien = $entityManager->getRepository(Bien::class)->find($idBien);
        $tipo = $entityManager->getRepository(Tipo::class)->find(($bien->getRamaIdRama())->getTipoIdTipo());

        //obtener ultimo movimiento del bien y datos del movimiento
        $pdf = new Reportes('P');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);
        $pdf->Ln(6);

        $pdf->SetFont('helvetica', 'B', 12);
        $pdf->MultiCell(180, 6, $tipo->getClasificacion() . "-02 [CESE-ASIGNACION] ", 0, 'R', 0, 1, '', '', true);
        $pdf->Ln(4);

        $pdf->SetFont('helvetica', 'B', 11);

//para alinear middle 

        $pdf->MultiCell(90, 15, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], 1, '', 0, 0, '', '', true, 0, false, true, 15, 'M', true);
        $pdf->MultiCell(90, 15, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], 1, 'R', 0, 1, '', '', true, 0, false, true, 15, 'M', true);
        $pdf->Ln(10);

        $pdf->MultiCell(180, 6, "CESE ASIGNACION " . $tipo->getClasificacion(), 'LRBT', 'C', 0, 1, '', '', true);

        if ($cambiaPlanta == 1 || $cambianLos2 == 1) {
            $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

            $pdf->SetFont('helvetica', '', 11);
            $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
            $pdf->MultiCell(140, 6, $arr_datos_bien['oficina'], "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

            $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(140, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

            $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(140, 7, $respCesePlanta, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

            $pdf->MultiCell(40, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(140, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        } else if ($cambiaFuncionario == 1 || $cambianLos2 == 1) {
            $pdf->SetFont('helvetica', 'B', 11);
            $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

            $pdf->SetFont('helvetica', '', 11);
            $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
            $pdf->MultiCell(140, 6, $arr_datos_bien['oficina'], "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

            $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(140, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

            $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(140, 7, $respCeseFunc, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        }
        $pdf->SetFont('helvetica', 'B', 11);
        $pdf->MultiCell(180, 6, "Datos del Bien: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->SetFont('helvetica', '', 11);
        $pdf->MultiCell(40, 7, "Código: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['codigo'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Descripción: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['descripcion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Marca - Modelo: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['marca'] . " / " . $arr_datos_bien['modelo'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $textoDetalle = "                  Nro Serie: " . $arr_datos_bien['nroserie'] . "   Nro Imei: " . $arr_datos_bien['nroimei'] . " Nro Sari: " . $arr_datos_bien['nrosari'];
        $pdf->MultiCell(180, 7, $textoDetalle, "RL", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 7, "                    Detalles: " . $arr_datos_bien['detalle'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 7, "          Observaciones: Cese de asignación", "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(180, 7, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 20, 'B', true);

        $pdf->MultiCell(180, 7, "Firma y Aclaracion - Persona que recepciona", "LRB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);

        $filename = "ceseAsignacion_B" . $idBien . "-C" . $idMovimiento;
        ob_end_clean();
        $pdf->Output("$filename.pdf", 'I');
        //  return $this->render('asignacion/new.html.twig', array('form' => $form->createView()));
        // genero una respuesta para la descarga del archivo
        $response = new BinaryFileResponse($file);
        $response->setContentDisposition(
                ResponseHeaderBag::DISPOSITION_ATTACHMENT,
                $filename
        );
        $response->deleteFileAfterSend(true);

        return $response;
    }

    //----------------------------------------------------------------------------------------------------------
    #[Route('/pdfCeseMovimientoPorDupli/{idBien}/{idMovimiento}', name: 'app_pdf_cese_porDupli', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function pdfCeseMovimientoPorDupli(Request $request, $idBien, $idMovimiento, EntityManagerInterface $entityManager): Response {
        //public function pdfAsignacion(Request $request,int $idBien,EntityManagerInterface $entityManager) {
        //obterner datos del bien
        //  $bien=getDatosBien($idBien);
        //$bienDatos = $entityManager->getRepository(Bien::class)->find($idBien);

        $cese = $entityManager->getRepository(CeseMovimiento::class)->findOneBy(array('movimientoIdMovimiento' => $idMovimiento));

        $responsableLastF = $cese->getMovimientoIdMovimientoCese()->getResponsableIdResponsableFunc();
        $responsableLastP = $cese->getMovimientoIdMovimientoCese()->getResponsableIdResponsablePlanta();
        $respoFunc = $cese->getMovimientoIdMovimientoNew()->getResponsableIdResponsableFunc();
        $respoPlanta = $cese->getMovimientoIdMovimientoNew()->getResponsableIdResponsablePlanta();

        $cambiaPlanta = 0;
        $cambiaFuncionario = 0;
        $cambianLos2 = 0;

        if ($responsableLastF == $respoFunc && $responsableLastP != $respoPlanta) { //si el responsable anterior funcionario es igual al que cargo en la asignacion el cese es del resp
            $respCesePlanta = $responsableLastP;
            $respoFunc = $responsableLastF;
            $cambiaPlanta = 1;
        }
        if ($responsableLastF != $respoFunc && $responsableLastP == $respoPlanta) {
            $respCeseFunc = $responsableLastF;
            $respCesePlanta = $responsableLastP;
            $cambiaFuncionario = 1;
        }
        if ($responsableLastF != $respoFunc && $responsableLastP != $respoPlanta) {
            $respCesePlanta = $responsableLastP;
            $respCeseFunc = $responsableLastF;
            $cambianLos2 = 1;
        }

        /*    echo $responsableLastF."<br>";
          echo $responsableLastP."<br>";
          echo $respoFunc." ".$respoPlanta ."<br>";
          echo $cambiaPlanta;
          die(); */
        $datosBien = new ObtenerDatosBien($entityManager);

        $arr_datos_bien = $datosBien->getDatosBien($idBien, $idMovimiento);
        $bien = $entityManager->getRepository(Bien::class)->find($idBien);
        $tipo = $entityManager->getRepository(Tipo::class)->find(($bien->getRamaIdRama())->getTipoIdTipo());

        //obtener ultimo movimiento del bien y datos del movimiento
        $pdf = new Reportes('P');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);

        $pdf->SetFont('helvetica', 'I', 7);
        $fechaGen = new \Datetime("now");

        $pdf->MultiCell(90, 6, "Fecha generación. " . $fechaGen->format('d-m-Y H:i:s'), 0, 'L', 0, 0, '', '', true);

        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(90, 6, $tipo->getClasificacion() . "-02 [CESE-ASIGNACION] ", 0, 'R', 0, 1, '', '', true);

        $pdf->SetFont('helvetica', 'B', 8);

//para alinear middle 

        $pdf->MultiCell(90, 7, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], 1, '', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->MultiCell(90, 7, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], 1, 'R', 0, 1, '', '', true, 0, false, true, 7, 'M', true);

        $pdf->MultiCell(180, 6, "CESE ASIGNACION " . $tipo->getClasificacion(), 'LRBT', 'C', 0, 1, '', '', true);

        if ($cambiaPlanta == 1 || $cambianLos2 == 1) {
            $pdf->MultiCell(180, 6, "CAMBIO RESPO PLANTA Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);

            $pdf->SetFont('helvetica', '', 8);
            /* $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
              $pdf->MultiCell(140, 6, $arr_datos_bien['oficina'], "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

              $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
              $pdf->MultiCell(140, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

              $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
              $pdf->MultiCell(140, 7, $respCesePlanta, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

              $pdf->MultiCell(40, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
              $pdf->MultiCell(140, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
             * 
             */
            $pdf->MultiCell(20, 7, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(70, 7, $arr_datos_bien['oficina'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

            $pdf->MultiCell(35, 7, "Ubicación: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(55, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

            $pdf->MultiCell(20, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(160, 7, $respCesePlanta, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

            //     $pdf->MultiCell(35, 7, "Responsable Superior: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            //    $pdf->MultiCell(55, 7, $respCeseFunc, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

            $pdf->MultiCell(20, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(160, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        }
        if ($cambiaFuncionario == 1 || $cambianLos2 == 1) {

            /* $pdf->SetFont('helvetica', 'B', 11);
              $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

              $pdf->SetFont('helvetica', '', 11);
              $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
              $pdf->MultiCell(140, 6, $arr_datos_bien['oficina'], "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

              $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
              $pdf->MultiCell(140, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

              $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
              $pdf->MultiCell(140, 7, $respCeseFunc, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
             * 
             */
            $pdf->SetFont('helvetica', 'B', 8);
            $pdf->MultiCell(180, 6, "CAMBIO FUNCIONARIO Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->SetFont('helvetica', '', 8);
            $pdf->MultiCell(20, 7, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(70, 7, $arr_datos_bien['oficina'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

            $pdf->MultiCell(35, 7, "Ubicación: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(55, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

            //    $pdf->MultiCell(20, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            //    $pdf->MultiCell(70, 7, $respCesePlanta, "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

            $pdf->MultiCell(35, 7, "Responsable Superior: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(145, 7, $respCeseFunc, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

            $pdf->MultiCell(20, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(160, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        }
        /* if ( $cambianLos2 == 1){
          $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);
          $pdf->SetFont('helvetica', '', 8);
          /* $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
          $pdf->MultiCell(140, 6, $arr_datos_bien['oficina'], "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

          $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
          $pdf->MultiCell(140, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

          $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
          $pdf->MultiCell(140, 7, $respCesePlanta, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

          $pdf->MultiCell(40, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
          $pdf->MultiCell(140, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
         * 
         */
        /* $pdf->MultiCell(20, 7, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          $pdf->MultiCell(70, 7, $arr_datos_bien['oficina'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

          $pdf->MultiCell(35, 7, "Ubicación: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          $pdf->MultiCell(55, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

          $pdf->MultiCell(20, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          $pdf->MultiCell(160, 7, $respCesePlanta, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

          //     $pdf->MultiCell(35, 7, "Responsable Superior: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          //    $pdf->MultiCell(55, 7, $respCeseFunc, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

          $pdf->MultiCell(20, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          $pdf->MultiCell(160, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

          $pdf->MultiCell(20, 7, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          $pdf->MultiCell(70, 7, $arr_datos_bien['oficina'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

          $pdf->MultiCell(35, 7, "Ubicación: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          $pdf->MultiCell(55, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

          //    $pdf->MultiCell(20, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          //    $pdf->MultiCell(70, 7, $respCesePlanta, "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

          $pdf->MultiCell(35, 7, "Responsable Superior: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          $pdf->MultiCell(55, 7, $respCeseFunc, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

          $pdf->MultiCell(20, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          $pdf->MultiCell(160, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

          } */
        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(180, 6, "Datos del Bien: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);

        $pdf->SetFont('helvetica', '', 7);
        $pdf->MultiCell(20, 7, "Código: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(20, 7, $arr_datos_bien['codigo'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Descripción: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['descripcion'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Marca-Modelo: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['marca'] . " / " . $arr_datos_bien['modelo'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $textoDetalle = "         Nro Serie: " . $arr_datos_bien['nroserie'] . "                  Nro Imei: " . $arr_datos_bien['nroimei'] . "             Nro Sari: " . $arr_datos_bien['nrosari'];

        $pdf->MultiCell(180, 7, $textoDetalle, "RL", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 7, "           Detalles: " . $arr_datos_bien['detalle'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        //$pdf->MultiCell(180, 7, "          Observaciones: Cese de asignación", "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 7, "Observaciones: Cese de asignación", "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        //$pdf->MultiCell(20, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        //f->MultiCell(160, 5, "____________________________________________________________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 5, 'B', true);
        $pdf->MultiCell(180, 3, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 3, 'B', true);

        if ($cambiaFuncionario == 1 || $cambiaPlanta) {
            $pdf->MultiCell(180, 20, "Firma y Aclaracion - Persona que recepciona", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 20, 'B', true);
        }
        if ($cambianLos2 == 1) {
            $pdf->MultiCell(180, 10, "Firma y Aclaracion - Persona que recepciona", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        }
        $pdf->SetFont('helvetica', 'I', 7);
        $pdf->MultiCell(180, 3, "Original para el usuario", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 3, 'B', true);

//***************DUPLICADO******************//
        if ($cambiaFuncionario == 1 || $cambiaPlanta) {
            $image_file0 = 'img/tijera1.jpg';
            $pdf->Ln();
            $pdf->MultiCell(180, 5, "_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _", "", '', 0, 1, '', '', true, 0, false, true, 5, 'B', true);
            $pdf->Image($image_file0, 6, 139, '', 7, 'JPG', '', 'T', true, 75, '', false, false, 0, false, false, false);
            $pdf->Ln();
             $image_file = 'img/logo_migyd.png';
        $pdf->Image($image_file, 15, 148, '', 10, 'PNG', '', 'T', true, 300, '', false, false, 0, false, false, false);
        $pdf->Ln();

        }

        if ($cambianLos2 == 1) {
            $image_file0 = 'img/tijera1.jpg';
            $pdf->MultiCell(180, 5, "_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _", "", '', 0, 1, '', '', true, 0, false, true, 5, 'B', true);
            $pdf->Image($image_file0, 6, 153, '', 7, 'JPG', '', 'T', true, 75, '', false, false, 0, false, false, false);
            $pdf->Ln();
            $image_file = 'img/logo_migyd.png';
            $pdf->Image($image_file, 15, 157, '', 10, 'PNG', '', 'T', true, 300, '', false, false, 0, false, false, false);
            $pdf->Ln();
        }
        /* $image_file = 'img/logo_migyd.png';
          $pdf->Image($image_file, 15, 157, '', 10, 'PNG', '', 'T', true, 300, '', false, false, 0, false, false, false);
          $pdf->Ln();
         */
        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(180, 6, $tipo->getClasificacion() . "-02 [CESE-ASIGNACION] ", 0, 'R', 0, 1, '', '', true);

        $pdf->SetFont('helvetica', 'B', 8);

//para alinear middle 

        $pdf->MultiCell(90, 7, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], 1, '', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->MultiCell(90, 7, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], 1, 'R', 0, 1, '', '', true, 0, false, true, 7, 'M', true);

        $pdf->MultiCell(180, 6, "CESE ASIGNACION " . $tipo->getClasificacion(), 'LRBT', 'C', 0, 1, '', '', true);
        if ($cambiaPlanta == 1 || $cambianLos2) {
            $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);

            $pdf->SetFont('helvetica', '', 8);
            /* $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
              $pdf->MultiCell(140, 6, $arr_datos_bien['oficina'], "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

              $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
              $pdf->MultiCell(140, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

              $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
              $pdf->MultiCell(140, 7, $respCesePlanta, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

              $pdf->MultiCell(40, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
              $pdf->MultiCell(140, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
             * 
             */
            $pdf->MultiCell(20, 7, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(70, 7, $arr_datos_bien['oficina'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

            $pdf->MultiCell(35, 7, "Ubicación: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(55, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

            $pdf->MultiCell(20, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(160, 7, $respCesePlanta, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

            /* $pdf->MultiCell(35, 7, "Responsable Superior: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
              $pdf->MultiCell(55, 7, $respCeseFunc, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
             */
            $pdf->MultiCell(20, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(160, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        }
        if ($cambiaFuncionario == 1 || $cambianLos2) {
            /* $pdf->SetFont('helvetica', 'B', 11);
              $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

              $pdf->SetFont('helvetica', '', 11);
              $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
              $pdf->MultiCell(140, 6, $arr_datos_bien['oficina'], "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

              $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
              $pdf->MultiCell(140, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

              $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
              $pdf->MultiCell(140, 7, $respCeseFunc, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
             * 
             */
            $pdf->SetFont('helvetica', 'B', 8);
            $pdf->MultiCell(180, 6, "CAMBIO FUNCIONARIO Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->SetFont('helvetica', '', 8);
            //            $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(20, 7, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(70, 7, $arr_datos_bien['oficina'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

            $pdf->MultiCell(35, 7, "Ubicación: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(55, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

            /* $pdf->MultiCell(20, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
              $pdf->MultiCell(70, 7, $respCesePlanta, "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
             */
            $pdf->MultiCell(35, 7, "Responsable Superior: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(145, 7, $respCeseFunc, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

            $pdf->MultiCell(20, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(160, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        }

        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(180, 6, "Datos del Bien: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);

        $pdf->SetFont('helvetica', '', 7);
        $pdf->MultiCell(20, 7, "Código: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(20, 7, $arr_datos_bien['codigo'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Descripción: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['descripcion'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Marca-Modelo: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['marca'] . " / " . $arr_datos_bien['modelo'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $textoDetalle = "         Nro Serie: " . $arr_datos_bien['nroserie'] . "                  Nro Imei: " . $arr_datos_bien['nroimei'] . "             Nro Sari: " . $arr_datos_bien['nrosari'];

        $pdf->MultiCell(180, 7, $textoDetalle, "RL", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 7, "           Detalles: " . $arr_datos_bien['detalle'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        //$pdf->MultiCell(180, 7, "          Observaciones: Cese de asignación", "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 7, "Observaciones: Cese de asignación", "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        //$pdf->MultiCell(20, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        //f->MultiCell(160, 5, "____________________________________________________________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 5, 'B', true);
        $pdf->MultiCell(180, 3, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 3, 'B', true);

        //$pdf->MultiCell(180, 10, "Firma y Aclaracion - Persona que recepciona", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        //$pdf->SetFont('helvetica', 'I', 7);
        if ($cambiaFuncionario == 1 || $cambiaPlanta) {
            $pdf->MultiCell(180, 20, "Firma y Aclaracion - Persona que recepciona", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 20, 'B', true);
        }
        if ($cambianLos2 == 1) {
            $pdf->MultiCell(180, 10, "Firma y Aclaracion - Persona que recepciona", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        }

        $pdf->MultiCell(180, 3, "Duplicado para informática", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 3, 'B', true);

        $filename = "ceseAsignacion_B" . $idBien . "-C" . $idMovimiento;
        ob_end_clean();
        $pdf->Output("$filename.pdf", 'I');
        //  return $this->render('asignacion/new.html.twig', array('form' => $form->createView()));
        // genero una respuesta para la descarga del archivo
        $response = new BinaryFileResponse($file);
        $response->setContentDisposition(
                ResponseHeaderBag::DISPOSITION_ATTACHMENT,
                $filename
        );
        $response->deleteFileAfterSend(true);

        return $response;
    }

}
