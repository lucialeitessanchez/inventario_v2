<?php

namespace App\Controller;

use App\Entity\Bien;
use App\Entity\Tipo;
use App\Entity\Rama;
use App\Entity\BiBaja;
use App\Entity\Responsable;
use App\Entity\TipoMovimiento;
use App\Entity\Movimiento;
use App\Entity\Oficina;
use App\Entity\Ubicacion;
use App\Entity\CeseMovimiento;
use App\Service\ObtenerDatosBien;
use App\Report\Reportes;
use App\Form\BiBajaType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;
use Symfony\Component\HttpFoundation\JsonResponse;
use Sensio\Bundle\FrameworkExtraBundle\Configuration\IsGranted;
    /**
    * @IsGranted("ROLE_JERARQUICO")
    */
#[Route('/bibaja')]
class BiBajaController extends AbstractController {
    /**
    * @IsGranted("ROLE_JERARQUICO")
    */
    #[Route('/new', name: 'app_bibaja_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response {

        $session = $request->getSession();
        $usuariocarga = $this->getUser()->getUsername();
        $userId = $this->getUser()->getId();
       
        if($this->getUser()->getUsername() == 'jimena lovaisa' || $this->getUser()->getUsername() == 'veronica vazquez'){

        
        $bibaja = new BiBaja();
        $form = $this->createForm(BiBajaType::class, $bibaja);
        $form->handleRequest($request);

        // los que son del formulario 
        // $asignacion
        // los que no son del formulario es decir estan sueltos
        // POST -> $request->request->get('campo');
        // GET -> $request->query->get('campo');
        // POST|GET -> $request->get('campo');

        $data = $request->request->all();

        //   $usuario_lista = $request->get('lista_usuario');

        if ($form->isSubmitted() && $form->isValid()) {


            $fechaMovimiento = new \DateTime($data['bi_baja']['fechaBaja']);

            $tipoMovimiento = $entityManager->getRepository(TipoMovimiento::class)->find(12);
            $idBien = preg_split("/[-]/", $request->request->get('codigoBien'));
            $bien = $entityManager->getRepository(Bien::class)->find($idBien[2]);
            $ultimoMovId = $bien->getUltimoIdMovimiento();
            $ultimoMovimiento = $entityManager->getRepository(Movimiento::class)->find($ultimoMovId);
            $ubicacion = $ultimoMovimiento->getUbicacionIdUbicacion();

            $oficina = $entityManager->getRepository(Oficina::class)->find($request->request->get('idoficina'));
            $respoPlanta = $entityManager->getRepository(Responsable::class)->find($request->request->get('idresponsableplanta'));
            $respoFunc = $entityManager->getRepository(Responsable::class)->find($request->request->get('idresponsablesuperior'));
            //agrego movimiento
            $movimiento = new Movimiento();
            $movimiento->setTipoMovimientoIdtipoMovimiento($tipoMovimiento);
            $movimiento->setEstadoBien('BAJA');
            $movimiento->setBienIdBien($bien);
            $movimiento->setOficinaIdOficina($request->request->get('idoficina'));
            $movimiento->setUbicacionIdUbicacion($oficina->getUbicacionIdUbicacion()->getIdUbicacion());
            $movimiento->setFechaMovimiento($fechaMovimiento);
            $movimiento->setUsuarioAlta($usuariocarga);
            $movimiento->setFechaAlta(new \DateTime());
            $movimiento->setResponsableIdResponsablePlanta($respoPlanta);
            $movimiento->setResponsableIdResponsableFunc($respoFunc);
            $movimiento->setObservacion($data['bi_baja']['observacion']);
            $entityManager->persist($movimiento);
            $entityManager->flush();

            //tomo el ultimo movimiento
            $idMovimiento = $movimiento->getIdMovimiento();

            //agrego la baja
            $bibaja->setMovimientoIdMovimiento($movimiento);
            $bibaja->setFechaBaja($fechaMovimiento);

            $bibaja->setObservacion($data['bi_baja']['observacion']);
            $bibaja->setResponsableIndicaBaja($data['bi_baja']['idResponsable']);

            $entityManager->persist($bibaja);
            $entityManager->flush();

            //actualizo ultimo movimiento en Bien
            $bien->setUltimoIdMovimiento($movimiento);
            $bien->setFechaBaja($fechaMovimiento);
            $entityManager->flush();
            //  }
            //por ultimo agrego Cese para los responsables de ese bien
            $movimientoCese = new Movimiento();
            $tipoMovimientoCese = $entityManager->getRepository(TipoMovimiento::class)->find(13);
            $movimientoCese->setTipoMovimientoIdtipoMovimiento($tipoMovimientoCese); //tipo cese
            $movimientoCese->setEstadoBien('ACTIVO');
            $movimientoCese->setBienIdBien($bien);
            $movimientoCese->setOficinaIdOficina($oficina->getIdOficina());
            $movimientoCese->setUbicacionIdUbicacion($ubicacion);
            $movimientoCese->setFechaMovimiento($fechaMovimiento);
            $movimientoCese->setUsuarioAlta($usuariocarga);
            $movimientoCese->setFechaAlta(new \DateTime());
            $movimientoCese->setResponsableIdResponsablePlanta($respoPlanta);
            $movimientoCese->setResponsableIdResponsableFunc($respoFunc);
            $movimientoCese->setObservacion('CESE MOVIMIENTO por BAJA DE BIEN');

            $entityManager->persist($movimientoCese);
            $entityManager->flush();

            //agrego movimiento de cese y datos del cese (no actualiza nada en BIEN)
            $cese = new CeseMovimiento();
            $cese->setFechaCese($fechaMovimiento);
            $cese->setObservacion("CESE MOVIMIENTO por BAJA DE BIEN");
            $cese->setMovimientoIdMovimiento($movimientoCese); // movimiento del cese del bien
            $cese->setMovimientoIdMovimientoCese($ultimoMovimiento); //movimiento que cesa (el anterior)
            $cese->setMovimientoIdMovimientoNew($movimiento); //movimiento de la baja
            $entityManager->persist($cese);
            $entityManager->flush();

            $mensaje_txt = "Se registró correctamente la BAJA del Bien con el Nro de Comprobante: <b>{$idMovimiento}</b> <a href='pdf/{$idBien[2]}/{$idMovimiento}' target='_blank'> ->>Imprimir comprobante</a> ";
            $mensaje_cese = "\nSe registró el CESE de Asignación para los responsables del Bien con el Nro de Comprobante: <b>{$movimientoCese->getIdMovimiento()}</b> <a href='pdfCeseMovimientoBaja/{$idBien[2]}/{$movimientoCese->getIdMovimiento()}' target='_blank'> ->>Imprimir comprobante</a> ";
            //pdfCeseVar/{$idBien[2]}/{$idMovimientoCese}/{$respCesePlanta}/{$respCeseFunc}
            $session->getFlashBag()->add('aviso', $mensaje_txt . "\n" . $mensaje_cese);

            return $this->redirectToRoute('app_bibaja_new', [], Response::HTTP_SEE_OTHER);
            //return $this->redirectToRoute('app_pdfAsignacion', array('idBien' => $idBien[2]), Response::HTTP_SEE_OTHER);
            // return $this->pdfAsignacion($request,$idBien[2]);
        }
        return $this->render('baja/new.html.twig', array('form' => $form->createView()));
            }
   return $this->render('login/denegado.html.twig');
    }

// -------------------------------------------------------------------

    /**
     * Registra una instacia de respuesta
     * 
     * @param Request $request Solicitud
     * @param EntityManagerInterface $entityManager Entity Manager
     * @param ManagerRegistry $doctrine 
     * 
     * @return Response Objeto JsonResponse
     */
    #[Route('/ubicacion/{idOficina}', name: 'app_ubicacion_oficina_bibaja', methods: ['GET'], requirements: ['idOficina' => '\d+'])]
    public function ubicacionOficina(Request $request, $idOficina, EntityManagerInterface $entityManager): Response {

        $oficina = $entityManager->getRepository(Oficina::class)->find($idOficina);

        $ubicacion = $entityManager->getRepository(Ubicacion::class)->find($oficina->getUbicacionIdUbicacion());

        $ubicacion_text = $ubicacion->getCalle() . " " . $ubicacion->getNro();

        return new JsonResponse($ubicacion_text);
    }

// -------------------------------------------------------------------

    #[Route('/dni/{idResponsable}', name: 'app_dni_responsable_bibaja', methods: ['GET'], requirements: ['idResponsable' => '\d+'])]
    public function dniResponsable(Request $request, $idResponsable, EntityManagerInterface $entityManager): Response {

        $responsable = $entityManager->getRepository(Responsable::class)->find($idResponsable);

        $responsable_dni = $responsable->getDni();

        return new JsonResponse($responsable_dni);
    }

// -------------------------------------------------------------------    
    #[Route('/buscabien/{idBien}', name: 'app_busca_bien_bibaja', methods: ['GET'], requirements: ['idBien' => '\d+'])]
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
            $movimiento_hist = $entityManager->getRepository(Movimiento::class)->findBy(array('bienIdBien' => $bienDatos->getIdBien()), array('fechaMovimiento' => 'desc'));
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
                $dato['ult_mov']['oficina'] = $oficina->getNombreOficina();
                $dato['ult_mov']['idoficina'] = $oficina->getIdOficina();
                $dato['ult_mov']['ubicacion'] = $ubicacion_text;
                $dato['ult_mov']['fecha_movimiento'] = $movimiento->getFechaMovimiento()->format("d-m-Y");
            }
        }
        return new JsonResponse($dato);
    }

// -------------------------------------------------------------------
    #[Route('/pdf/{idBien}/{idMovimiento}', name: 'app_pdfBibaja', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function pdfBIBaja(Request $request, $idBien, $idMovimiento, EntityManagerInterface $entityManager): Response {
        //public function pdfAsignacion(Request $request,int $idBien,EntityManagerInterface $entityManager) {
        //obterner datos del bien
        //  $bien=getDatosBien($idBien);
        $datosBien = new ObtenerDatosBien($entityManager);

        $arr_datos_bien = $datosBien->getDatosBien($idBien, $idMovimiento);

        //obtener ultimo movimiento del bien y datos del movimiento
        $pdf = new Reportes('P');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);
        $pdf->Ln(6);

        // limpiar el buffer de datos
        //   $filename = 'alta.pdf';
        // $cache_dir = $this->getParameter('kernel.cache_dir');
        //$file = $cache_dir. DIRECTORY_SEPARATOR .$filename;
        //$file = tempnam($cache_dir, 'reporte_bien');
        $bien=$entityManager->getRepository(Bien::class)->find($idBien);
        $tipo = $entityManager->getRepository(Tipo::class)->find(($bien->getRamaIdRama())->getTipoIdTipo());    
        
        $pdf->SetFont('helvetica', 'B', 12);
        $pdf->MultiCell(180, 6, $tipo->getClasificacion()."-12 [".$tipo->getClasificacion()." BAJA] ", 0, 'R', 0, 1, '', '', true);
        $pdf->Ln(4);

        $pdf->SetFont('helvetica', 'B', 11);

//para alinear middle 
//$pdf->MultiCell(90, 15, 'teszt', '1', 'C', false, 1, 1, true, 0, false, true, 15,  'M', true);
        $pdf->MultiCell(90, 10, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], "BRLT", '', 0, 0, '', '', true, 0, false, true, 8, 'M', true);
        $pdf->MultiCell(90, 10, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], "BRT", 'R', 0, 1, '', '', true, 0, false, true, 8, 'M', true);
        //$pdf->MultiCell(90, 10, "", "LRB", '', 0, 0, '', '', true, 0, false, true, 8, 'M', true);
        // $pdf->MultiCell(90, 10, "FECHA DEVOLUCIÓN: ...." . $arr_datos_bien['fechaEstimadaDevolucion'] . "....", "RB", 'R', 0, 1, '', '', true, 0, false, true, 8, 'M', true);

        $pdf->Ln(5);

        $pdf->MultiCell(180, 6, $tipo->getClasificacion()." DADO DE BAJA", 'LRBT', 'C', 0, 1, '', '', true, 0, false, true, 6, 'M', true);
        $pdf->MultiCell(180, 6, "Último Responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->SetFont('helvetica', '', 11);
        $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 6, $arr_datos_bien['oficina'], "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['responsableplanta'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Responsable Superior: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['responsablefunc'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->SetFont('helvetica', 'B', 11);
        $pdf->MultiCell(180, 6, "Motivo de baja: ", "RL", 'l', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->SetFont('helvetica', '', 11);
        $pdf->MultiCell(30, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(150, 7, $arr_datos_bien['motivo'] . " - " . $arr_datos_bien['observaciones_baja'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->SetFont('helvetica', 'B', 11);
        $pdf->MultiCell(180, 6, "Datos del ".$tipo->getClasificacion().":", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->SetFont('helvetica', '', 11);
        $pdf->MultiCell(40, 7, "Código: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['codigo'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Descripción: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['descripcion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Marca - Modelo: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['marca'] . " / " . $arr_datos_bien['modelo'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        /**/
        $textoDetalle = "                  Nro Serie: " . $arr_datos_bien['nroserie'] . "   Nro Imei: " . $arr_datos_bien['nroimei'] . " Nro Sari: " . $arr_datos_bien['nrosari'];
        $pdf->MultiCell(180, 7, $textoDetalle, "RL", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 7, "                    Detalles: " . $arr_datos_bien['detalle'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        // $pdf->MultiCell(180, 7, "          Daño Detectado: " . $arr_datos_bien['daniodetectado'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 7, "          Observaciones: " . $arr_datos_bien['detalle'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'LR', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'LR', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        //  $pdf->MultiCell(40, 7, "", "L", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        // $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'LR', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'LR', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 10, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->Ln(5);
        $pdf->MultiCell(180, 7, "", "LTR", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(80, 30, "Autorizante: " . $arr_datos_bien['responsable_indica_baja'], "LB", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(100, 7, "Firma autorizante", "RB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);

        $filename = "baja_B" . $idBien . "-C" . $idMovimiento;
        ob_end_clean();
        $pdf->Output("$filename.pdf", 'I');
//        return $this->render('asignacion/new.html.twig', array('form' => $form->createView()));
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
    #[Route('/pdfCeseMovimientoBaja/{idBien}/{idMovimiento}', name: 'app_pdf_ceseBaja', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function pdfCeseMovimientoBaja(Request $request, $idBien, $idMovimiento, EntityManagerInterface $entityManager): Response {
        //public function pdfAsignacion(Request $request,int $idBien,EntityManagerInterface $entityManager) {
        //obterner datos del bien
        //  $bien=getDatosBien($idBien);
        //$bienDatos = $entityManager->getRepository(Bien::class)->find($idBien);

        $cese = $entityManager->getRepository(CeseMovimiento::class)->findOneBy(array('movimientoIdMovimiento' => $idMovimiento));

        $responsableLastF = $cese->getMovimientoIdMovimientoCese()->getResponsableIdResponsableFunc();

        $responsableLastP = $cese->getMovimientoIdMovimientoCese()->getResponsableIdResponsablePlanta();

   
        /*      if ($responsableLastF == $respoFunc && $responsableLastP != $respoPlanta) { //si el responsable anterior funcionario es igual al que cargo en la asignacion el cese es del resp
          $respCesePlanta = $responsableLastP;
          $respoFunc = $respoFunc;
          $cambiaPlanta = 1;
          }
          if ($responsableLastF != $respoFunc && $responsableLastP == $respoPlanta) {
          $respCeseFunc = $responsableLastF;
          $respCesePlanta = $respoPlanta;
          $cambiaFuncionario = 1;
          }
          if ($responsableLastF != $respoFunc && $responsableLastP != $respoPlanta) {
          $respCesePlanta = $responsableLastP;
          $respCeseFunc = $responsableLastF;
          $cambianLos2 = 1;
          }
         */

        $datosBien = new ObtenerDatosBien($entityManager);
        $bien=$entityManager->getRepository(Bien::class)->find($idBien);
        $tipo = $entityManager->getRepository(Tipo::class)->find(($bien->getRamaIdRama())->getTipoIdTipo());    

        $arr_datos_bien = $datosBien->getDatosBien($idBien, $idMovimiento);

        //obtener ultimo movimiento del bien y datos del movimiento
        $pdf = new Reportes('P');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);
        $pdf->Ln(6);

        $pdf->SetFont('helvetica', 'B', 12);
        $pdf->MultiCell(180, 6, $tipo->getClasificacion()."-02 [CESE-ASIGNACION] ", 0, 'R', 0, 1, '', '', true);
        $pdf->Ln(4);

        $pdf->SetFont('helvetica', 'B', 11);

//para alinear middle 

        $pdf->MultiCell(90, 15, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], 1, '', 0, 0, '', '', true, 0, false, true, 15, 'M', true);
        $pdf->MultiCell(90, 15, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], 1, 'R', 0, 1, '', '', true, 0, false, true, 15, 'M', true);
        $pdf->Ln(10);

        $pdf->MultiCell(180, 6, "CESE ASIGNACION ".$tipo->getClasificacion(), 'LRBT', 'C', 0, 1, '', '', true);
        //if ($cambiaPlanta == 1 || $cambianLos2 == 1) {
            $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

            $pdf->SetFont('helvetica', '', 11);
            $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
            $pdf->MultiCell(140, 6, $arr_datos_bien['oficina'], "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

            $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(140, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

            $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(140, 7, $responsableLastP, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

            $pdf->MultiCell(40, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(140, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
      //  }
        //if ($cambiaFuncionario == 1 || $cambianLos2 == 1) {
            $pdf->SetFont('helvetica', 'B', 11);
            $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

            $pdf->SetFont('helvetica', '', 11);
            $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
            $pdf->MultiCell(140, 6, $arr_datos_bien['oficina'], "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

            $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(140, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

            $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(140, 7, $responsableLastF, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
      //  }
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

      
      //  if ($cambianLos2 == 1) {
            $pdf->MultiCell(90, 7, "Firma y Aclaracion - " . $responsableLastF, "LRB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);
            $pdf->MultiCell(90, 7, "Firma y Aclaracion - " . $responsableLastP, "RB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);
       // }
        $filename = "ceseAsignacion_B" . $idBien . "-C" . $idMovimiento;
        ob_end_clean();
        $pdf->Output("$filename.pdf", 'I');
//        return $this->render('asignacion/new.html.twig', array('form' => $form->createView()));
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
