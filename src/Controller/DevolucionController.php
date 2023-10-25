<?php

namespace App\Controller;

use App\Entity\Bien;
use App\Entity\Tipo;
use App\Entity\Rama;
use App\Entity\Prestamo;
use App\Entity\Devolucion;
use App\Entity\Responsable;
use App\Entity\TipoMovimiento;
use App\Entity\Movimiento;
use App\Entity\Oficina;
use App\Entity\Ubicacion;
use App\Entity\Usuario;
use App\Service\ObtenerDatosBien;
use App\Service\ObtenerDatosMovimiento;
use App\Report\Reportes;
use App\Form\DevolucionType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;
use Symfony\Component\HttpFoundation\JsonResponse;

#[Route('/devolucion')]
class DevolucionController extends AbstractController {

    #[Route('/new', name: 'app_devolucion_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response {

        $session = $request->getSession();
        $usuariocarga = $this->getUser()->getUsername();
        $userId = $this->getUser()->getId();

        $devolucion = new Devolucion();

        $form = $this->createForm(DevolucionType::class, $devolucion);
        $form->handleRequest($request);

        // los que son del formulario 
        // $asignacion
        // los que no son del formulario es decir estan sueltos
        // POST -> $request->request->get('campo');
        // GET -> $request->query->get('campo');
        // POST|GET -> $request->get('campo');

        $data = $request->request->all();

        $usuario_lista = $request->get('lista_usuario');

        if ($form->isSubmitted() && $form->isValid()) {



            $fechaMovimiento = new \DateTime($data['devolucion']['fechaDevolucion']);

            $tipoMovimiento = $entityManager->getRepository(TipoMovimiento::class)->find(4);

            $idBien = preg_split("/[-]/", $request->get('codigo'));
            //print_r($idBien);
            // die();
            $bien = $entityManager->getRepository(Bien::class)->find($idBien[2]);

            //oficina a la que se devuelve ->"informatica"->id:19
            $oficina = $entityManager->getRepository(Oficina::class)->find(19);
            //id_responsable que tiene dato de area_idArea
            $respoPlanta = $entityManager->getRepository(Responsable::class)->find(2);
            //id_responsable que coincida con area_idArea del responsable y sea funcionario
            $respoFunc = $entityManager->getRepository(Responsable::class)->find(61);

            //agrego movimiento
            $movimiento = new Movimiento();
            $movimiento->setTipoMovimientoIdtipoMovimiento($tipoMovimiento);
            $movimiento->setEstadoBien('ACTIVO');
            $movimiento->setBienIdBien($bien);
            $movimiento->setOficinaIdOficina(19);
            $movimiento->setUbicacionIdUbicacion($oficina->getUbicacionIdUbicacion()->getIdUbicacion());
            $movimiento->setFechaMovimiento($fechaMovimiento);

            $movimiento->setUsuarioAlta($usuariocarga);
            $movimiento->setFechaAlta(new \DateTime());
            $movimiento->setResponsableIdResponsablePlanta($respoPlanta);
            $movimiento->setResponsableIdResponsableFunc($respoFunc);
            $movimiento->setObservacion($data['devolucion']['observacion']);
            $entityManager->persist($movimiento);
            $entityManager->flush();

            //tomo el ultimo movimiento
            $idMovimiento = $movimiento->getIdMovimiento();

            //agrego movimiento
            // $prestamo = $entityManager->getRepository(Prestamo::class)->find($data['devolucion']['idPrestamo']);
            $prestamo = $entityManager->getRepository(Prestamo::class)->findBy(array('movimientoIdMovimiento' => $request->get('idPrestamo')));
            foreach ($prestamo as $value) {
                $obj_prestamo = $entityManager->getRepository(Prestamo::class)->find($value->getIdPrestamo());
            }
            $devolucion->setMovimientoIdMovimiento($movimiento);
            $devolucion->setPrestamoIdPrestamo($obj_prestamo);
            $devolucion->setCondicionBiDevuelto($data['devolucion']['condicionBiDevuelto']);
            $devolucion->setObservacion($data['devolucion']['observacion']);
            $devolucion->setApenomQuienDevuelve($data['devolucion']['apenomQuienDevuelve']);
            $devolucion->setApenomReceptorFirmante($data['devolucion']['apenomReceptorFirmante']);

            $entityManager->persist($devolucion);
            $entityManager->flush();
//doy de baja el prestamo

            $obj_prestamo->setFechaBaja($fechaMovimiento);
            //$entityManager->persist($prestamo);
            //$prestamo->flush();
            //actualizo ultimo movimiento en Bien
            $bien->setUltimoIdMovimiento($movimiento);

            $entityManager->flush();
            //  }


            $mensaje_txt = "Se guardó correctamente la DEVOLUCIÓN con el Nro de Comprobante: <b>{$idMovimiento}</b> <a href='pdf/{$idBien[2]}/{$idMovimiento}' target='_blank'> ->>Imprimir comprobante</a> ";
            $session->getFlashBag()->add('aviso', $mensaje_txt);

            return $this->redirectToRoute('app_devolucion_new', [], Response::HTTP_SEE_OTHER);
            //return $this->redirectToRoute('app_pdfAsignacion', array('idBien' => $idBien[2]), Response::HTTP_SEE_OTHER);
            // return $this->pdfAsignacion($request,$idBien[2]);
        }
        return $this->render('devolucion/new.html.twig', array('form' => $form->createView()));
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
    #[Route('/ubicacion/{idOficina}', name: 'app_ubicacion_oficina_devolucion', methods: ['GET'], requirements: ['idOficina' => '\d+'])]
    public function ubicacionOficina(Request $request, $idOficina, EntityManagerInterface $entityManager): Response {

        $oficina = $entityManager->getRepository(Oficina::class)->find($idOficina);

        $ubicacion = $entityManager->getRepository(Ubicacion::class)->find($oficina->getUbicacionIdUbicacion());

        $ubicacion_text = $ubicacion->getCalle() . " " . $ubicacion->getNro();

        return new JsonResponse($ubicacion_text);
    }

// -------------------------------------------------------------------

    #[Route('/dni/{idResponsable}', name: 'app_dni_responsable_devolucion', methods: ['GET'], requirements: ['idResponsable' => '\d+'])]
    public function dniResponsable(Request $request, $idResponsable, EntityManagerInterface $entityManager): Response {

        $responsable = $entityManager->getRepository(Responsable::class)->find($idResponsable);

        $responsable_dni = $responsable->getDni();

        return new JsonResponse($responsable_dni);
    }

// -------------------------------------------------------------------    
    #[Route('/buscabien/{idBien}', name: 'app_busca_bien_devolucion', methods: ['GET'], requirements: ['idBien' => '\d+'])]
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

    #[Route('/buscacomprobante/{idPrestamo}', name: 'app_devolucion_busca_comprobante', methods: ['GET'], requirements: ['idPrestamo' => '\d+'])]
    public function buscaComprobante(Request $request, $idPrestamo, EntityManagerInterface $entityManager): Response {

        $prestamo = $entityManager->getRepository(Prestamo::class)->findBy(array('movimientoIdMovimiento' => $idPrestamo));

        if (isset($prestamo)) {
            //  foreach($prestamo as $value)
            //$idMovimiento = $prestamo['movimientoIdMovimiento'];
            //$dato=$movimiento->getIdMovimiento();

            $datosMovimiento = new ObtenerDatosMovimiento($entityManager);

            $arr_datos_movimiento = $datosMovimiento->getDatosMovimiento($idPrestamo);

            $dato = $arr_datos_movimiento;
        }
        return new JsonResponse($dato);
    }

// -------------------------------------------------------------------
    #[Route('/pdf/{idBien}/{idMovimiento}', name: 'app_pdfDevolucion', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function pdfDevolucion(Request $request, $idBien, $idMovimiento, EntityManagerInterface $entityManager): Response {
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
        $pdf->SetFont('helvetica', 'B', 12);
        $pdf->MultiCell(180, 6, "BI-04 [DEVOLUCION] ", 0, 'R', 0, 1, '', '', true);
        $pdf->Ln(4);

        $pdf->SetFont('helvetica', 'B', 11);

//para alinear middle 
//$pdf->MultiCell(90, 15, 'teszt', '1', 'C', false, 1, 1, true, 0, false, true, 15,  'M', true);
        $pdf->MultiCell(90, 12, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], "RLT", '', 0, 0, '', '', true, 0, false, true, 10, 'M', true);
        //$pdf->MultiCell(90, 10, "FECHA: ...." . $arr_datos_bien['fecha_ultimo_mov'] . "....", "RT", 'R', 0, 1, '', '', true, 0, false, true, 8, 'M', true);
        //$pdf->MultiCell(90, 10, "", "LRB", '', 0, 0, '', '', true, 0, false, true, 8, 'M', true);
        $pdf->SetFont('helvetica', 'B', 10);
        $pdf->MultiCell(90, 12, "NRO COMPROBANTE PRESTAMO: " . $arr_datos_bien['comp_prestamo'], "TR", 'R', 0, 1, '', '', true, 0, false, true, 10, 'M', true);
        $pdf->SetFont('helvetica', 'B', 11);
        $pdf->MultiCell(90, 10, "                         FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], "LBR", 'L', 0, 0, '', '', true, 0, false, true, 8, 'M', true);
        $pdf->MultiCell(90, 10, "", "LRB", 'R', 0, 1, '', '', true, 0, false, true, 10, 'M', true);
        $pdf->Ln(6);

        $pdf->MultiCell(180, 6, "DEVOLUCIÓN BIEN DE USO", 'LRBT', 'C', 0, 1, '', '', true);
        $pdf->MultiCell(180, 6, "Responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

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
        $pdf->MultiCell(180, 6, "Datos del BI: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->SetFont('helvetica', '', 11);
        $pdf->MultiCell(40, 7, "Código: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['codigo'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Descripción: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['descripcion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Marca - Modelo: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['marca'] . " / " . $arr_datos_bien['modelo'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        /*
          $pdf->MultiCell(40, 7, "Nro Serie: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          $pdf->MultiCell(30, 7, $arr_datos_bien['nroserie'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          $pdf->MultiCell(40, 7, "Nro Imei: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          $pdf->MultiCell(15, 7, $arr_datos_bien['nroimei'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          $pdf->MultiCell(40, 7, "Nro Sari: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          $pdf->MultiCell(15, 7, $arr_datos_bien['nrosari'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

          $pdf->MultiCell(40, 7, "Detalles: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          $pdf->MultiCell(140, 7, $arr_datos_bien['detalle'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

          $pdf->MultiCell(40, 7, "Condición al devolver: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
          $pdf->MultiCell(140, 7, $arr_datos_bien['condicionBiDevuelto'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

          $pdf->MultiCell(40, 7, "Observaciones: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
          $pdf->MultiCell(140, 7, $arr_datos_bien['detalle'] . "", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

          $pdf->MultiCell(40, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
          $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
          $pdf->MultiCell(40, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
          $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
          $pdf->MultiCell(40, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
          $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
          //$pdf->MultiCell(40, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
          $pdf->MultiCell(180, 7, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

          //$pdf->MultiCell(180, 7, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 20, 'B', true);
          $pdf->Ln(5);
         */
        $textoDetalle = "                  Nro Serie: " . $arr_datos_bien['nroserie'] . "   Nro Imei: " . $arr_datos_bien['nroimei'] . " Nro Sari: " . $arr_datos_bien['nrosari'];
        $pdf->MultiCell(180, 7, $textoDetalle, "RL", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 7, "                    Detalles: " . $arr_datos_bien['detalle'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 7, "          Condición al devolver: " . $arr_datos_bien['condicionBiDevuelto'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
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

        $pdf->MultiCell(90, 7, "", "LT", 'L', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(90, 7, "Receptor", "LRTB", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(90, 7, "", "LR", 'L', 0, 0, '', '', true, 0, false, true, 15, 'B', true);
        $pdf->MultiCell(90, 7, "", "R", 'L', 0, 1, '', '', true, 0, false, true, 15, 'B', true);

        $pdf->MultiCell(90, 7, "Firma Resp Devolución: " . $arr_datos_bien['quienDevuelve'], "LRB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);
        $pdf->MultiCell(90, 7, "Firma Receptor: " . $arr_datos_bien['quienRecibe'], "RB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);

        $filename = "devolucion_B" . $idBien . "-C" . $idMovimiento;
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
    #[Route('/pdfPorDupli/{idBien}/{idMovimiento}', name: 'app_pdfDevolucionPorDupli', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function pdfDevolucionPorDupli(Request $request, $idBien, $idMovimiento, EntityManagerInterface $entityManager): Response {
        //public function pdfAsignacion(Request $request,int $idBien,EntityManagerInterface $entityManager) {
        //obterner datos del bien
        //  $bien=getDatosBien($idBien);
        $datosBien = new ObtenerDatosBien($entityManager);

        $arr_datos_bien = $datosBien->getDatosBien($idBien, $idMovimiento);
        $bien = $entityManager->getRepository(Bien::class)->find($idBien);
        $tipo = $entityManager->getRepository(Tipo::class)->find(($bien->getRamaIdRama())->getTipoIdTipo());
        //obtener ultimo movimiento del bien y datos del movimiento
        $pdf = new Reportes('P');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);
        $pdf->Ln(6);

        // limpiar el buffer de datos
        //   $filename = 'alta.pdf';
        // $cache_dir = $this->getParameter('kernel.cache_dir');
        //$file = $cache_dir. DIRECTORY_SEPARATOR .$filename;
        //$file = tempnam($cache_dir, 'reporte_bien');
        $pdf->SetFont('helvetica', 'I', 7);
        $fechaGen = new \Datetime("now");
        //$pdf->SetFont('helvetica', 'B', 12);
        $pdf->MultiCell(90, 6, "Fecha generación. " . $fechaGen->format('d-m-Y H:i:s'), 0, 'L', 0, 0, '', '', true);
        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(90, 6, $tipo->getClasificacion() . "-04 [DEVOLUCION] ", 0, 'R', 0, 1, '', '', true);

        $pdf->SetFont('helvetica', 'B', 8);

//para alinear middle 
//$pdf->MultiCell(90, 15, 'teszt', '1', 'C', false, 1, 1, true, 0, false, true, 15,  'M', true);

        $pdf->MultiCell(60, 7, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], "RLT", '', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->MultiCell(60, 7, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], "RT", 'L', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        //$pdf->MultiCell(90, 7, "", "LRB", '', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->MultiCell(60, 7, "NRO COMPROBANTE PRESTAMO: " . $arr_datos_bien['comp_prestamo'], "RT", 'R', 0, 1, '', '', true, 0, false, true, 7, 'M', true);

        $pdf->MultiCell(180, 6, "DEVOLUCIÓN " . $tipo->getClasificacion(), 'LRBT', 'C', 0, 1, '', '', true);

        $pdf->MultiCell(180, 6, "Responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);

        $pdf->SetFont('helvetica', '', 8);

        $pdf->MultiCell(20, 7, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(70, 7, $arr_datos_bien['oficina'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(35, 7, "Ubicación: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(55, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(70, 7, $arr_datos_bien['responsableplanta'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(35, 7, "Responsable Superior: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(55, 7, $arr_datos_bien['responsablefunc'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(160, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(180, 7, "Datos del BI: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->SetFont('helvetica', '', 7);
        $pdf->MultiCell(20, 7, "Código: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(20, 7, $arr_datos_bien['codigo'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Descripción: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['descripcion'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Marca-Modelo: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['marca'] . " / " . $arr_datos_bien['modelo'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $textoDetalle = "         Nro Serie: " . $arr_datos_bien['nroserie'] . "                  Nro Imei: " . $arr_datos_bien['nroimei'] . "             Nro Sari: " . $arr_datos_bien['nrosari'];

        $pdf->MultiCell(180, 7, $textoDetalle, "RL", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(90, 7, "           Detalles: " . $arr_datos_bien['detalle'], "L", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(90, 7, "          Condición al devolver: " . $arr_datos_bien['condicionBiDevuelto'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 7, "Observaciones: " . $arr_datos_bien['observacion'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(160, 5, "____________________________________________________________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 5, 'B', true);

        $pdf->MultiCell(180, 7, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(90, 7, "", "LT", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(90, 7, "", "LRT", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(90, 3, "", "LR", 'L', 0, 0, '', '', true, 0, false, true, 3, 'B', true);
        $pdf->MultiCell(90, 3, "", "LR", 'L', 0, 1, '', '', true, 0, false, true, 3, 'B', true);

        $pdf->MultiCell(90, 7, "Firma Resp Devolución: " . $arr_datos_bien['quienDevuelve'], "LRB", 'C', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(90, 7, "Firma Receptor: " . $arr_datos_bien['quienRecibe'], "RB", 'C', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->SetFont('helvetica', 'I', 7);
        $pdf->MultiCell(180, 5, "Original para el usuario", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 5, 'B', true);

        //*************DUPLICADO****************
        $image_file0 = 'img/tijera1.jpg';
        $pdf->MultiCell(180, 4, "_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _", "", '', 0, 1, '', '', true, 0, false, true, 5, 'B', true);
        $pdf->Image($image_file0, 4, 150, '', 7, 'JPG', '', 'T', true, 75, '', false, false, 0, false, false, false);
        $pdf->Ln();

        $image_file = 'img/logo_migyd.png';
        //$pdf->Ln(55);
        $pdf->Image($image_file, 15, 154, '', 10, 'PNG', '', 'T', true, 300, '', false, false, 0, false, false, false);
        $pdf->Ln();

        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(180, 6, $tipo->getClasificacion() . "-04 [DEVOLUCION] ", 0, 'R', 0, 1, '', '', true);

        $pdf->SetFont('helvetica', 'B', 8);

//para alinear middle 
//$pdf->MultiCell(90, 15, 'teszt', '1', 'C', false, 1, 1, true, 0, false, true, 15,  'M', true);

        $pdf->MultiCell(60, 7, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], "RLT", '', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->MultiCell(60, 7, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], "RT", 'L', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        //$pdf->MultiCell(90, 7, "", "LRB", '', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->MultiCell(60, 7, "NRO COMPROBANTE PRESTAMO: " . $arr_datos_bien['comp_prestamo'], "RT", 'R', 0, 1, '', '', true, 0, false, true, 7, 'M', true);

        $pdf->MultiCell(180, 6, "DEVOLUCIÓN " . $tipo->getClasificacion(), 'LRBT', 'C', 0, 1, '', '', true);

        $pdf->MultiCell(180, 6, "Responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);

        $pdf->SetFont('helvetica', '', 8);

        $pdf->MultiCell(20, 7, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(70, 7, $arr_datos_bien['oficina'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(35, 7, "Ubicación: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(55, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(70, 7, $arr_datos_bien['responsableplanta'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(35, 7, "Responsable Superior: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(55, 7, $arr_datos_bien['responsablefunc'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(160, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(180, 7, "Datos del BI: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->SetFont('helvetica', '', 7);
        $pdf->MultiCell(20, 7, "Código: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(20, 7, $arr_datos_bien['codigo'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Descripción: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['descripcion'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Marca-Modelo: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['marca'] . " / " . $arr_datos_bien['modelo'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $textoDetalle = "         Nro Serie: " . $arr_datos_bien['nroserie'] . "                  Nro Imei: " . $arr_datos_bien['nroimei'] . "             Nro Sari: " . $arr_datos_bien['nrosari'];

        $pdf->MultiCell(180, 7, $textoDetalle, "RL", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(90, 7, "           Detalles: " . $arr_datos_bien['detalle'], "L", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(90, 7, "          Condición al devolver: " . $arr_datos_bien['condicionBiDevuelto'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 7, "Observaciones: " . $arr_datos_bien['observacion'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(160, 5, "____________________________________________________________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 5, 'B', true);

        $pdf->MultiCell(180, 7, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(90, 7, "", "LT", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(90, 7, "", "LRT", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(90, 3, "", "LR", 'L', 0, 0, '', '', true, 0, false, true, 3, 'B', true);
        $pdf->MultiCell(90, 3, "", "LR", 'L', 0, 1, '', '', true, 0, false, true, 3, 'B', true);

        $pdf->MultiCell(90, 7, "Firma Resp Devolución: " . $arr_datos_bien['quienDevuelve'], "LRB", 'C', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(90, 7, "Firma Receptor: " . $arr_datos_bien['quienRecibe'], "RB", 'C', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->SetFont('helvetica', 'I', 7);
        $pdf->MultiCell(180, 5, "Duplicado para informática", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 5, 'B', true);

        $filename = "devolucion_B" . $idBien . "-C" . $idMovimiento;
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
