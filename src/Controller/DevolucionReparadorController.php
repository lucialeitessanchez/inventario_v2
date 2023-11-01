<?php

namespace App\Controller;

use App\Entity\Bien;
use App\Entity\Tipo;
use App\Entity\Rama;
use App\Entity\BiDaniado;
use App\Entity\EnvioReparacion;
use App\Entity\DevolucionReparador;
use App\Entity\Responsable;
use App\Entity\TipoMovimiento;
use App\Entity\Movimiento;
use App\Entity\Oficina;
use App\Entity\Ubicacion;
use App\Entity\Reparador;
//use App\Entity\Usuario;
use App\Service\ObtenerDatosBien;
use App\Service\ObtenerDatosMovimiento;
use App\Report\Reportes;
use App\Form\DevolucionReparadorType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;
use Symfony\Component\HttpFoundation\JsonResponse;

#[Route('/devolucionreparador')]
class DevolucionReparadorController extends AbstractController {

    #[Route('/new', name: 'app_devolucion_reparador_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response {

        $session = $request->getSession();
        $usuariocarga = $this->getUser()->getUsername();
        $userId = $this->getUser()->getId();

        $devolucionreparador = new DevolucionReparador();

        $form = $this->createForm(DevolucionReparadorType::class, $devolucionreparador);
        $form->handleRequest($request);

        // los que son del formulario 
        // $asignacion
        // los que no son del formulario es decir estan sueltos
        // POST -> $request->request->get('campo');
        // GET -> $request->query->get('campo');
        // POST|GET -> $request->get('campo');

        $data = $request->request->all();

        // $usuario_lista = $request->get('lista_usuario');

        if ($form->isSubmitted() && $form->isValid()) {

            $fechaMovimiento = new \DateTime($data['devolucion_reparador']['fechaDevolucion']);

            $tipoMovimiento = $entityManager->getRepository(TipoMovimiento::class)->find(7);

            $idBien = preg_split("/[-]/", $request->get('codigo'));
            //print_r($idBien);
            // die();
            $bien = $entityManager->getRepository(Bien::class)->find($idBien[2]);

            $oficina = $entityManager->getRepository(Oficina::class)->find($request->request->get('idoficina'));
            $respoPlanta = $entityManager->getRepository(Responsable::class)->find($request->request->get('idresponsableplanta'));
            $respoFunc = $entityManager->getRepository(Responsable::class)->find($request->request->get('idresponsablesuperior'));
            //agrego movimiento
            $movimiento = new Movimiento();
            $movimiento->setTipoMovimientoIdtipoMovimiento($tipoMovimiento);
            $movimiento->setEstadoBien('ACTIVO');
            $movimiento->setBienIdBien($bien);
            $movimiento->setOficinaIdOficina($oficina->getIdOficina());
            $movimiento->setUbicacionIdUbicacion($oficina->getUbicacionIdUbicacion()->getIdUbicacion());
            $movimiento->setFechaMovimiento($fechaMovimiento);

            $movimiento->setUsuarioAlta($usuariocarga);
            $movimiento->setFechaAlta(new \DateTime());
            $movimiento->setResponsableIdResponsablePlanta($respoPlanta);
            $movimiento->setResponsableIdResponsableFunc($respoFunc);
            $movimiento->setObservacion($data['devolucion_reparador']['observacion']);
            $entityManager->persist($movimiento);
            $entityManager->flush();

            //tomo el ultimo movimiento
            $idMovimiento = $movimiento->getIdMovimiento();

            //busco envio reparacion
            $envioreparacion = $entityManager->getRepository(EnvioReparacion::class)->findBy(array('movimientoIdMovimiento' => $request->request->get('idEnvioReparacion')));
            foreach ($envioreparacion as $value) {
                $obj_envioreparacion = $entityManager->getRepository(EnvioReparacion::class)->find($value->getIdEnvioReparacion());
            }

            // $reparador = $entityManager->getRepository(Reparador::class)->find($data['envio_reparacion']['idReparador']);

            $devolucionreparador->setMovimientoIdMovimiento($movimiento);
            $devolucionreparador->setEnvioReparacionIdEnvioReparacion($obj_envioreparacion);
            $devolucionreparador->setFechaDevolucion($fechaMovimiento);
            if ($data['devolucion_reparador']['condicion'] == 1)
                $devolucionreparador->setCondicion('REPARADO');
            if ($data['devolucion_reparador']['condicion'] == 0)
                $devolucionreparador->setCondicion('NO REPARADO');

            //$fechaEstimadaDevolucion = new \DateTime($data['envio_reparacion']['fechaEstimadaDevolucion']);
            //$envioreparacion->setFechaEstimadaDevolucion($fechaEstimadaDevolucion);
            //$envioreparacion->setReparadorIdReparador($reparador);
            //$envioreparacion->setContactoReparador($reparador->getContactoReparador());
            //$envioreparacion->setDomicilioReparador($reparador->getDomicilioReparador());
            //$envioreparacion->setTelefono($reparador->getTelefonoReparador());
            //$envioreparacion->setEmail($reparador->getEmailReparador());
            $devolucionreparador->setObservacion($data['devolucion_reparador']['observacion']);
            $entityManager->persist($devolucionreparador);
            $entityManager->flush();

            //actualizo ultimo movimiento en Bien
            $bien->setUltimoIdMovimiento($movimiento);

            $entityManager->flush();
            //  }


            $mensaje_txt = "Se guardó correctamente la DEVOLUCIÓN del REPARADOR: <b>{$idMovimiento}</b> <a href='pdfPorDupli/{$idBien[2]}/{$idMovimiento}' target='_blank'> ->>Imprimir comprobante</a> ";
            $session->getFlashBag()->add('aviso', $mensaje_txt);

            return $this->redirectToRoute('app_devolucion_reparador_new', [], Response::HTTP_SEE_OTHER);
            //return $this->redirectToRoute('app_pdfAsignacion', array('idBien' => $idBien[2]), Response::HTTP_SEE_OTHER);
            // return $this->pdfAsignacion($request,$idBien[2]);
        }
        return $this->render('devolucion_reparador/new.html.twig', array('form' => $form->createView()));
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
    #[Route('/ubicacion/{idOficina}', name: 'app_ubicacion_oficina_devolucion_reparador', methods: ['GET'], requirements: ['idOficina' => '\d+'])]
    public function ubicacionOficina(Request $request, $idOficina, EntityManagerInterface $entityManager): Response {

        $oficina = $entityManager->getRepository(Oficina::class)->find($idOficina);

        $ubicacion = $entityManager->getRepository(Ubicacion::class)->find($oficina->getUbicacionIdUbicacion());

        $ubicacion_text = $ubicacion->getCalle() . " " . $ubicacion->getNro();

        return new JsonResponse($ubicacion_text);
    }

// -------------------------------------------------------------------

    #[Route('/dni/{idResponsable}', name: 'app_dni_responsable_devolucion_reparador', methods: ['GET'], requirements: ['idResponsable' => '\d+'])]
    public function dniResponsable(Request $request, $idResponsable, EntityManagerInterface $entityManager): Response {

        $responsable = $entityManager->getRepository(Responsable::class)->find($idResponsable);

        $responsable_dni = $responsable->getDni();

        return new JsonResponse($responsable_dni);
    }

// -------------------------------------------------------------------    
    #[Route('/buscabien/{idBien}', name: 'app_busca_bien_devolucion_reparador', methods: ['GET'], requirements: ['idBien' => '\d+'])]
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
                $dato['ult_mov']['tipomovimiento'] = $tipo_movimiento->getMovimiento();
                $dato['ult_mov']['respoplanta'] = $respoPlanta->getNombre();
                $dato['ult_mov']['respofunc'] = $respoFunc->getNombre();
                $dato['ult_mov']['oficina'] = $oficina->getNombreOficina();
                $dato['ult_mov']['ubicacion'] = $ubicacion_text;
                $dato['ult_mov']['fecha_movimiento'] = $movimiento->getFechaMovimiento()->format("d-m-Y");
            }
        }
        return new JsonResponse($dato);
    }

// -------------------------------------------------------------------

    #[Route('/buscacomprobante/{idEnvioReparacion}', name: 'app_devolucion_reparador_busca_comprobante', methods: ['GET'], requirements: ['idEnvioReparacion' => '\d+'])]
    public function buscaComprobante(Request $request, $idEnvioReparacion, EntityManagerInterface $entityManager): Response {

        $envioReparacion = $entityManager->getRepository(EnvioReparacion::class)->findBy(array('movimientoIdMovimiento' => $idEnvioReparacion));

        if (isset($envioReparacion)) {
            //  foreach($prestamo as $value)
            //$idMovimiento = $prestamo['movimientoIdMovimiento'];
            //$dato=$movimiento->getIdMovimiento();

            $datosMovimiento = new ObtenerDatosMovimiento($entityManager);

            $arr_datos_movimiento = $datosMovimiento->getDatosMovimiento($idEnvioReparacion);

            $dato = $arr_datos_movimiento;
        }
        return new JsonResponse($dato);
    }

// -------------------------------------------------------------------
    #[Route('/pdf/{idBien}/{idMovimiento}', name: 'app_pdfDevolucionReparador', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function pdfDevolucionReparador(Request $request, $idBien, $idMovimiento, EntityManagerInterface $entityManager): Response {
        //public function pdfAsignacion(Request $request,int $idBien,EntityManagerInterface $entityManager) {
        //obterner datos del bien
        //  $bien=getDatosBien($idBien);
        $datosBien = new ObtenerDatosBien($entityManager);

        $arr_datos_bien = $datosBien->getDatosBien($idBien, $idMovimiento);

        //obtener ultimo movimiento del bien y datos del movimiento
        $pdf = new Reportes('P');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);
        $pdf->Ln(2);

        // limpiar el buffer de datos
        //   $filename = 'alta.pdf';
        // $cache_dir = $this->getParameter('kernel.cache_dir');
        //$file = $cache_dir. DIRECTORY_SEPARATOR .$filename;
        //$file = tempnam($cache_dir, 'reporte_bien');
        $pdf->SetFont('helvetica', 'B', 12);
        $pdf->MultiCell(180, 6, "BI-07 [DEVOLUCIÓN REPARADOR] ", 0, 'R', 0, 1, '', '', true);
        $pdf->Ln(4);

        $pdf->SetFont('helvetica', 'B', 11);

//para alinear middle 
//$pdf->MultiCell(90, 15, 'teszt', '1', 'C', false, 1, 1, true, 0, false, true, 15,  'M', true);
        /*  $pdf->MultiCell(90, 12, "NRO COMPROBANTE: " . $arr_datos_bien['comp_devolucion'], "RLT", '', 0, 0, '', '', true, 0, false, true, 10, 'M', true);
          $pdf->MultiCell(90, 10, "FECHA: ...." , "RT", 'R', 0, 0, '', '', true, 0, false, true, 8, 'M', true);
          $pdf->MultiCell(90, 10, "", "LR", '', 0, 0, '', '', true, 0, false, true, 8, 'M', true);
          $pdf->SetFont('helvetica', 'B', 10);
          $pdf->MultiCell(90, 12, "NRO COMPROBANTE ENVIO: " . $arr_datos_bien['comp_envio'], "TR", 'R', 0, 0, '', '', true, 0, false, true, 10, 'M', true);
          $pdf->SetFont('helvetica', 'B', 11);
          $pdf->MultiCell(90, 10, "                         FECHA: " . $arr_datos_bien['fechaDevolucion'], "LBR", 'L', 0, 0, '', '', true, 0, false, true, 8, 'M', true);
          $pdf->MultiCell(90, 10, "", "LRB", 'R', 0, 1, '', '', true, 0, false, true, 10, 'M', true);
          $pdf->Ln(6);
         */
        $pdf->MultiCell(90, 12, "NRO COMPROBANTE: " . $arr_datos_bien['comp_devolucion'], "RLT", '', 0, 0, '', '', true, 0, false, true, 10, 'M', true);
        //$pdf->MultiCell(90, 10, "FECHA: ...." . $arr_datos_bien['fecha_ultimo_mov'] . "....", "RT", 'R', 0, 1, '', '', true, 0, false, true, 8, 'M', true);
        //$pdf->MultiCell(90, 10, "", "LRB", '', 0, 0, '', '', true, 0, false, true, 8, 'M', true);
        $pdf->SetFont('helvetica', 'B', 10);
        $pdf->MultiCell(90, 12, "NRO COMPROBANTE ENVIO: " . $arr_datos_bien['comp_envio'], "TR", 'R', 0, 1, '', '', true, 0, false, true, 10, 'M', true);
        $pdf->SetFont('helvetica', 'B', 11);
        $pdf->MultiCell(90, 10, "                         FECHA: " . $arr_datos_bien['fechaDevolucion'], "LBR", 'L', 0, 0, '', '', true, 0, false, true, 8, 'M', true);
        $pdf->MultiCell(90, 10, "", "LRB", 'R', 0, 1, '', '', true, 0, false, true, 10, 'M', true);
        $pdf->Ln(6);
        $pdf->MultiCell(180, 6, "DEVOLUCIÓN REPARADOR", 'LRBT', 'C', 0, 1, '', '', true);
        //$pdf->MultiCell(180, 6, "Responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->SetFont('helvetica', '', 11);
        //  $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        //  $pdf->MultiCell(140, 6, $arr_datos_bien['oficina'], "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        //  $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        //  $pdf->MultiCell(140, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        //  $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        //  $pdf->MultiCell(140, 7, $arr_datos_bien['responsableplanta'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        //  $pdf->MultiCell(40, 7, "Responsable Superior: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        //  $pdf->MultiCell(140, 7, $arr_datos_bien['responsablefunc'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        //  $pdf->MultiCell(40, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        //  $pdf->MultiCell(140, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->SetFont('helvetica', 'B', 11);
        $pdf->MultiCell(180, 6, "Datos del BI: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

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
        //$pdf->MultiCell(180, 7, "        Daño detectado: " . $arr_datos_bien['daniodetectado'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 7, "                 Reparador: " . $arr_datos_bien['reparador'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        //  $pdf->MultiCell(180, 7, "   Contacto Reparador: " . $arr_datos_bien['contactoreparador'] . "    -  Teléfono: " . $arr_datos_bien['telefono'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 7, "                  Condición: " . $arr_datos_bien['condicion'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 7, "          Observaciones: " . $arr_datos_bien['observacion'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "", "L", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'LR', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'LR', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'LR', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'LR', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'LR', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 10, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->Ln(5);

        $pdf->MultiCell(90, 7, "", "LT", 'L', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(90, 7, "Receptor", "LRTB", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(90, 7, "", "LR", 'L', 0, 0, '', '', true, 0, false, true, 15, 'B', true);
        $pdf->MultiCell(90, 7, "", "R", 'L', 0, 1, '', '', true, 0, false, true, 15, 'B', true);

        $pdf->MultiCell(90, 7, "Firma y Aclaración resp devolución", "LRB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);
        $pdf->MultiCell(90, 7, "Firma resp recepción: " . $arr_datos_bien['quien_recibe'], "RB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);

        $filename = "devolucionReparador_B" . $idBien . "-C" . $idMovimiento;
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

// -------------------------------------------------------------------
    #[Route('/pdfPorDupli/{idBien}/{idMovimiento}', name: 'app_pdfDevolucionReparadorPorDupli', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function pdfDevolucionReparadorPorDupli(Request $request, $idBien, $idMovimiento, EntityManagerInterface $entityManager): Response {

        $datosBien = new ObtenerDatosBien($entityManager);

        $arr_datos_bien = $datosBien->getDatosBien($idBien, $idMovimiento);
        $bien = $entityManager->getRepository(Bien::class)->find($idBien);
        $tipo = $entityManager->getRepository(Tipo::class)->find(($bien->getRamaIdRama())->getTipoIdTipo());

        //obtener ultimo movimiento del bien y datos del movimiento
        $pdf = new Reportes('P');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);
        $pdf->Ln(2);

        // limpiar el buffer de datos
        //   $filename = 'alta.pdf';
        // $cache_dir = $this->getParameter('kernel.cache_dir');
        //$file = $cache_dir. DIRECTORY_SEPARATOR .$filename;
        //$file = tempnam($cache_dir, 'reporte_bien');
        $pdf->SetFont('helvetica', 'I', 7);
        $fechaGen = new \Datetime("now");

        $pdf->MultiCell(90, 6, "Fecha generación. " . $fechaGen->format('d-m-Y H:i:s'), 0, 'L', 0, 0, '', '', true);
        $pdf->SetFont('helvetica', 'B', 8);

        $pdf->MultiCell(90, 6, $tipo->getClasificacion() . "-07 [DEVOLUCIÓN REPARADOR] ", 0, 'R', 0, 1, '', '', true);
        $pdf->Ln(4);

        $pdf->SetFont('helvetica', 'B', 7);

//para alinear middle 
//$pdf->MultiCell(90, 15, 'teszt', '1', 'C', false, 1, 1, true, 0, false, true, 15,  'M', true);

        $pdf->MultiCell(60, 7, "NRO COMPROBANTE: " . $arr_datos_bien['comp_devolucion'], "BTL", '', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->MultiCell(30, 7, "FECHA: " . $arr_datos_bien['fechaDevolucion'], "BTR", 'L', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->SetFont('helvetica', 'B', 7);
        $pdf->MultiCell(90, 7, "NRO COMPROBANTE BI DAÑADO: " . $arr_datos_bien['comp_envio'], "BTR", 'R', 0, 1, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->SetFont('helvetica', 'B', 7);

        $pdf->MultiCell(180, 6, "DEVOLUCIÓN REPARADOR", 'LRBT', 'C', 0, 1, '', '', true);

        $pdf->SetFont('helvetica', 'B', 7);
        $pdf->MultiCell(180, 6, "Datos del BI: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);

        $pdf->SetFont('helvetica', '', 7);
        $pdf->MultiCell(20, 7, "Código: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(20, 7, $arr_datos_bien['codigo'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Descripción: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['descripcion'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Marca-Modelo: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['marca'] . " / " . $arr_datos_bien['modelo'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $textoDetalle = "         Nro Serie: " . $arr_datos_bien['nroserie'] . "                  Nro Imei: " . $arr_datos_bien['nroimei'] . "             Nro Sari: " . $arr_datos_bien['nrosari'];

        $pdf->MultiCell(180, 7, $textoDetalle, "RL", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 7, "         Detalles: " . $arr_datos_bien['detalle'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 7, "        Reparador: " . $arr_datos_bien['reparador'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 7, "        Condición: " . $arr_datos_bien['condicion'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 7, "          Observaciones: " . $arr_datos_bien['observacion'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "", "L", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'LR', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'LR', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 10, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(90, 7, "", "LR", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(90, 7, "", "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(90, 7, "Firma y Aclaración resp devolución", "LRB", 'C', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(90, 7, "Firma resp recepción: " . $arr_datos_bien['quien_recibe'], "RB", 'C', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(180, 3, "Original para el usuario", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 3, 'B', true);

        //*************DUPLICADO****************
        $image_file0 = 'img/tijera1.jpg';
        $pdf->MultiCell(180, 4, "_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _", "", '', 0, 1, '', '', true, 0, false, true, 5, 'B', true);
        $pdf->Image($image_file0, 5, 148, '', 7, 'JPG', '', 'T', true, 75, '', false, false, 0, false, false, false);
        $pdf->Ln();

        $image_file = 'img/logo_migyd.png';
        //$pdf->Ln(55);
        $pdf->Image($image_file, 15, 157, '', 10, 'PNG', '', 'T', true, 300, '', false, false, 0, false, false, false);
        $pdf->Ln();
        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(180, 6, $tipo->getClasificacion() . "-06 [ENVIO REPARACIÓN] ", 0, 'R', 0, 1, '', '', true);

        $pdf->SetFont('helvetica', 'B', 7);

//para alinear middle 
//$pdf->MultiCell(90, 15, 'teszt', '1', 'C', false, 1, 1, true, 0, false, true, 15,  'M', true);

        $pdf->MultiCell(60, 7, "NRO COMPROBANTE: " . $arr_datos_bien['comp_devolucion'], "BTL", '', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->MultiCell(30, 7, "FECHA: " . $arr_datos_bien['fechaDevolucion'], "BTR", 'L', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->SetFont('helvetica', 'B', 7);
        $pdf->MultiCell(90, 7, "NRO COMPROBANTE BI DAÑADO: " . $arr_datos_bien['comp_envio'], "BTR", 'R', 0, 1, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->SetFont('helvetica', 'B', 7);

        $pdf->MultiCell(180, 6, "DEVOLUCIÓN REPARADOR", 'LRBT', 'C', 0, 1, '', '', true);

        $pdf->SetFont('helvetica', 'B', 7);
        $pdf->MultiCell(180, 6, "Datos del BI: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);

        $pdf->SetFont('helvetica', '', 7);
        $pdf->MultiCell(20, 7, "Código: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(20, 7, $arr_datos_bien['codigo'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Descripción: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['descripcion'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Marca-Modelo: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['marca'] . " / " . $arr_datos_bien['modelo'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $textoDetalle = "         Nro Serie: " . $arr_datos_bien['nroserie'] . "                  Nro Imei: " . $arr_datos_bien['nroimei'] . "             Nro Sari: " . $arr_datos_bien['nrosari'];

        $pdf->MultiCell(180, 7, $textoDetalle, "RL", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 7, "         Detalles: " . $arr_datos_bien['detalle'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 7, "        Reparador: " . $arr_datos_bien['reparador'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 7, "        Condición: " . $arr_datos_bien['condicion'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 7, "          Observaciones: " . $arr_datos_bien['observacion'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'LR', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'LR', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 10, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(90, 7, "", "LR", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(90, 7, "", "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(90, 7, "Firma y Aclaración resp devolución", "LRB", 'C', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(90, 7, "Firma resp recepción: " . $arr_datos_bien['quien_recibe'], "RB", 'C', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(180, 3, "Duplicado para informática", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 3, 'B', true);

        $filename = "devolucionReparador_B" . $idBien . "-C" . $idMovimiento;
        ob_end_clean();
        $pdf->Output("$filename.pdf", 'I');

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
