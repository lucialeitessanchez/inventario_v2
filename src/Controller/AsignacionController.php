<?php

namespace App\Controller;

use App\Entity\Bien;
use App\Entity\Tipo;
use App\Entity\Rama;
use App\Entity\Asignacion;
use App\Entity\CeseMovimiento;
use App\Entity\Responsable;
use App\Entity\TipoMovimiento;
use App\Entity\Movimiento;
use App\Entity\Oficina;
use App\Entity\Ubicacion;
use App\Entity\Usuario;
use App\Service\ObtenerDatosBien;
use App\Report\Reportes;
use App\Form\AsignacionType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;
use Symfony\Component\HttpFoundation\JsonResponse;

#[Route('/asignacion')]
class AsignacionController extends AbstractController {

    //----------------------------- cese ------------------------------------------------------- */

    #[Route('/new', name: 'app_asignacion_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response {

        $session = $request->getSession();
        $usuariocarga = $this->getUser()->getUsername();
        $userId = $this->getUser()->getId();

        $asignacion = new Asignacion();
        $form = $this->createForm(AsignacionType::class, $asignacion);
        $form->handleRequest($request);

        // los que son del formulario 
        // $asignacion
        // los que no son del formulario es decir estan sueltos
        // POST -> $request->request->get('campo');
        // GET -> $request->query->get('campo');
        // POST|GET -> $request->get('campo');

        $data = $request->request->all();

        $usuario_lista = $request->get('lista_usuario');
        $respCesePlanta = '';
        $respCeseFunc = '';
        if ($form->isSubmitted() && $form->isValid()) {

            $fechaMovimiento = new \DateTime($data['asignacion']['fechaAsignacion']);

            $tipoMovimiento = $entityManager->getRepository(TipoMovimiento::class)->find(2);
            $idBien = preg_split("/[-]/", $request->request->get('codigoBien'));
            $bien = $entityManager->getRepository(Bien::class)->find($idBien[2]);
            $oficina = $entityManager->getRepository(Oficina::class)->find($data['asignacion']['idOficina']);
            $respoPlanta = $entityManager->getRepository(Responsable::class)->find($data['asignacion']['idResponsable']);
            $respoFunc = $entityManager->getRepository(Responsable::class)->find($data['asignacion']['idResponsableFunc']);

            //aca tengo que buscar el movimiento antes de ser guardado y comparar lo que cambia
            $mov = $bien->getUltimoIdMovimiento();
            $movimientoLast = $entityManager->getRepository(Movimiento::class)->find($mov); //como no se guardo en la BD el nuevo movimiento tengo el anterior guardado

            $idMovimientoLast = $movimientoLast->getIdMovimiento(); //ultimo movimiento antes del cese
            $idOficinaLast = $movimientoLast->getOficinaIdOficina();
            $ubicacionLast = $movimientoLast->getUbicacionIdUbicacion();
            $responsableLastP = $movimientoLast->getResponsableIdResponsablePlanta();
            $responsableLastF = $movimientoLast->getResponsableIdResponsableFunc();
            $respCese = 1;

            //por ahora solo se contempla que cambie uno, no los dos OJO
            /* if ($responsableLastF == $respoFunc && $responsableLastP != $respoPlanta) { //si el responsable anterior funcionario es igual al que cargo en la asignacion el cese es del resp
              $respCese = $responsableLastP;
              } else if ($responsableLastP == $respoPlanta && $responsableLastF != $respoFunc) { //si el de planta es el mismo al que ya estaba, entonces el cese es de parte del funcionario
              $respCese = $responsableLastF;
              }
             */
            $cambiaPlanta = 0;
            $cambiaFuncionario = 0;
            $cambianLos2 = 0;
            $nocambian = 0;

            if ($responsableLastF == $respoFunc && $responsableLastP != $respoPlanta) { //si el responsable anterior funcionario es igual al que cargo en la asignacion el cese es del resp
                $respCesePlanta = $responsableLastP;
                $respCeseFunc = $respoFunc;
                // $respoFunc = $respoFunc;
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
            //para los casos que se asigna a la misma persona que lo ingreso - 03/10/2023
            if ($responsableLastF == $respoFunc && $responsableLastP == $respoPlanta) { //si el responsable anterior funcionario es igual al que cargo en la asignacion el cese es del resp
                $respCesePlanta = $responsableLastP;
                $respCeseFunc = $respoFunc;
                // $respoFunc = $respoFunc;
                $nocambian = 1;
            }

            //agrego movimiento de cese
            $movimientoCese = new Movimiento();
            $tipoMovimientoCese = $entityManager->getRepository(TipoMovimiento::class)->find(13);
            $movimientoCese->setTipoMovimientoIdtipoMovimiento($tipoMovimientoCese); //tipo cese
            $movimientoCese->setEstadoBien('ACTIVO');
            $movimientoCese->setBienIdBien($bien);
            $movimientoCese->setOficinaIdOficina($idOficinaLast);
            $movimientoCese->setUbicacionIdUbicacion($ubicacionLast);
            $movimientoCese->setFechaMovimiento($fechaMovimiento);
            $movimientoCese->setUsuarioAlta($usuariocarga);
            $movimientoCese->setFechaAlta(new \DateTime());
            $movimientoCese->setResponsableIdResponsablePlanta($respCesePlanta);
            $movimientoCese->setResponsableIdResponsableFunc($respCeseFunc);
            $movimientoCese->setObservacion('CESE MOVIMIENTO');

            $entityManager->persist($movimientoCese);
            $entityManager->flush();
            $idMovimientoCese = $movimientoCese->getIdMovimiento();

            //agrego movimiento de asignacion
            $movimiento = new Movimiento();
            $movimiento->setTipoMovimientoIdtipoMovimiento($tipoMovimiento);
            $movimiento->setEstadoBien('ACTIVO');
            $movimiento->setBienIdBien($bien);
            $movimiento->setOficinaIdOficina($data['asignacion']['idOficina']);
            $movimiento->setUbicacionIdUbicacion($oficina->getUbicacionIdUbicacion()->getIdUbicacion());
            $movimiento->setFechaMovimiento($fechaMovimiento);
            $movimiento->setUsuarioAlta($usuariocarga);
            $movimiento->setFechaAlta(new \DateTime());
            $movimiento->setResponsableIdResponsablePlanta($respoPlanta);
            $movimiento->setResponsableIdResponsableFunc($respoFunc);
            $movimiento->setObservacion($data['asignacion']['observacion']);

            $entityManager->persist($movimiento);
            $entityManager->flush();
            $idMovimiento = $movimiento->getIdMovimiento();

            //agrego movimiento de cese y datos del cese (no actualiza nada en BIEN)
            $cese = new CeseMovimiento();
            $cese->setFechaCese($fechaMovimiento);
            $cese->setObservacion($data['asignacion']['observacion']);
            $cese->setMovimientoIdMovimiento($movimientoCese); // movimiento del cese del bien
            $cese->setMovimientoIdMovimientoCese($movimientoLast); //movimiento que cesa (el anterior)
            $cese->setMovimientoIdMovimientoNew($movimiento); //movimiento de la nueva asignacion
            $entityManager->persist($cese);
            $entityManager->flush();

            //agrego asignacion
            $asignacion->setMovimientoIdMovimiento($movimiento);
            $entityManager->persist($asignacion);
            $entityManager->flush();

            //guardo usuarios asignados
            if ($request->request->get('lista_usuario')) {
                $arr_usuarios = preg_split("/[,]/", $request->request->get('lista_usuario'));
                for ($i = 0; $i < count($arr_usuarios); $i++) {
                    $objUsuario = new Usuario();
                    $objUsuario->setApenomUsuario($arr_usuarios[$i]);
                    $objUsuario->setMovimientoIdMovimiento($movimiento);
                    $entityManager->persist($objUsuario);
                    $entityManager->flush();
                    unset($objUsuario);
                }
            }

            //actualizo ultimo movimiento en Bien correspondiente a la ASIGNACION
            $bien->setUltimoIdMovimiento($movimiento);
            $entityManager->persist($bien);
            $entityManager->flush();

            $mensaje1 = "";
            $mensaje2 = "";
            $mensaje3 = "";
            $mensaje4 = "";
            if ($cambiaPlanta == 1) {
                $mensaje1 = "<a href='pdfCesePorDupli/{$idBien[2]}/{$idMovimientoCese}/{$respCesePlanta}' target='_blank'>Imprimir Cese Resp.Planta</a> "; //link del cese
            }
            if ($cambiaFuncionario == 1) {
                $mensaje2 = " / " . "<a href='pdfCesePorDupli/{$idBien[2]}/{$idMovimientoCese}/{$respCeseFunc}' target='_blank'>Imprimir Cese Resp.Func.</a> "; //link del cese
            }
            if ($cambianLos2 == 1) {
                $mensaje3 = "<a href='pdfCeseVarPorDupli/{$idBien[2]}/{$idMovimientoCese}/{$respCesePlanta}/{$respCeseFunc}' target='_blank'>Imprimir Comprobante/s de Cese/s</a> ";
            }
            if ($nocambian == 1) {
                $mensaje4 = "";
            }

            $mensaje_txt = "Se guardó correctamente el cese con el Nro de Comprobante: <b>{$idMovimiento}</b> \n" . "<a href='pdfPorDupli/{$idBien[2]}/{$idMovimiento}' target='_blank'>Imprimir Comprobante Asignación</a> ";
            $session->getFlashBag()->add('aviso', $mensaje_txt . " / " . $mensaje1 . $mensaje2 . $mensaje3 . $mensaje4);

            return $this->redirectToRoute('app_asignacion_new', [], Response::HTTP_SEE_OTHER);
            //return $this->redirectToRoute('app_pdfAsignacion', array('idBien' => $idBien[2]), Response::HTTP_SEE_OTHER);
            // return $this->pdfAsignacion($request,$idBien[2]);
        }
        return $this->render('asignacion/new.html.twig', array('form' => $form->createView()));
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
    #[Route('/ubicacion/{idOficina}', name: 'app_ubicacion_oficina', methods: ['GET'], requirements: ['idOficina' => '\d+'])]
    public function ubicacionOficina(Request $request, $idOficina, EntityManagerInterface $entityManager): Response {

        $oficina = $entityManager->getRepository(Oficina::class)->find($idOficina);

        $ubicacion = $entityManager->getRepository(Ubicacion::class)->find($oficina->getUbicacionIdUbicacion());

        $ubicacion_text = $ubicacion->getCalle() . " " . $ubicacion->getNro();

        return new JsonResponse($ubicacion_text);
    }

// -------------------------------------------------------------------

    #[Route('/dni/{idResponsable}', name: 'app_dni_responsable', methods: ['GET'], requirements: ['idResponsable' => '\d+'])]
    public function dniResponsable(Request $request, $idResponsable, EntityManagerInterface $entityManager): Response {

        $responsable = $entityManager->getRepository(Responsable::class)->find($idResponsable);

        $responsable_dni = $responsable->getDni();

        return new JsonResponse($responsable_dni);
    }

// -------------------------------------------------------------------    
    #[Route('/buscabien/{idBien}', name: 'app_busca_bien', methods: ['GET'], requirements: ['idBien' => '\d+'])]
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
            $movimiento_hist = $entityManager->getRepository(Movimiento::class)->findBy(array('bienIdBien' => $bienDatos->getIdBien()), array('idMovimiento' => 'desc'));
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
                $idmov = $bienDatos->getUltimoIdMovimiento();
                $movimiento = $entityManager->getRepository(Movimiento::class)->find($bienDatos->getUltimoIdMovimiento());
                $respoPlanta = $movimiento->getResponsableIdResponsablePlanta();
                $respoFunc = $movimiento->getResponsableIdResponsableFunc();
                $tipo_movimiento = $movimiento->getTipoMovimientoIdtipoMovimiento();
                //$idOficina=$movimiento->getOficinaIdOficina();
                $oficina = $entityManager->getRepository(Oficina::class)->find($movimiento->getOficinaIdOficina());
                $ubicacion = $entityManager->getRepository(Ubicacion::class)->find($oficina->getUbicacionIdUbicacion());
                $ubicacion_text = $ubicacion->getCalle() . " " . $ubicacion->getNro();
            }
            $dato['idmov'] = $idmov;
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
    #[Route('/pdf/{idBien}/{idMovimiento}', name: 'app_pdfAsignacion', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function pdfAsignacion(Request $request, $idBien, $idMovimiento, EntityManagerInterface $entityManager): Response {
        //public function pdfAsignacion(Request $request,int $idBien,EntityManagerInterface $entityManager) {
        //obterner datos del bien

        $datosBien = new ObtenerDatosBien($entityManager);

        $arr_datos_bien = $datosBien->getDatosBien($idBien, $idMovimiento);
        /*    echo "<pre>";
          print_r($arr_datos_bien);
          echo "</pre>";
          die(); */
        /* busco usuarios asignados para mostrar */
        if (isset($arr_datos_bien['usuarios'])) {
            $listaUsuarios = "";
            for ($i = 0; $i < count($arr_datos_bien['usuarios']); $i++) {
                $listaUsuarios .= $arr_datos_bien['usuarios'][$i] . ", ";
            }
        }
        //   echo $listaUsuarios;die();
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
        $pdf->MultiCell(180, 6, "BI-02 [ASIGNACION] ", 0, 'R', 0, 1, '', '', true);
        $pdf->Ln(4);

        $pdf->SetFont('helvetica', 'B', 11);

//para alinear middle 
//$pdf->MultiCell(90, 15, 'teszt', '1', 'C', false, 1, 1, true, 0, false, true, 15,  'M', true);
        $pdf->MultiCell(90, 15, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], 1, '', 0, 0, '', '', true, 0, false, true, 15, 'M', true);
        $pdf->MultiCell(90, 15, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], 1, 'R', 0, 1, '', '', true, 0, false, true, 15, 'M', true);
        $pdf->Ln(10);

        $pdf->MultiCell(180, 6, "ASIGNACIÓN BIEN DE USO", 'LRBT', 'C', 0, 1, '', '', true);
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
        $textoDetalle = "                  Nro Serie: " . $arr_datos_bien['nroserie'] . "   Nro Imei: " . $arr_datos_bien['nroimei'] . " Nro Sari: " . $arr_datos_bien['nrosari'];
        $pdf->MultiCell(180, 7, $textoDetalle, "RL", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 7, "                    Detalles: " . $arr_datos_bien['detalle'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 7, "          Observaciones: " . $arr_datos_bien['observacion'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        if (isset($listaUsuarios)) {
            $pdf->MultiCell(40, 7, "Usuarios asignados ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
            $pdf->MultiCell(140, 7, $listaUsuarios, "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        } else {
            $pdf->MultiCell(40, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
            $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        }
        $pdf->MultiCell(40, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(180, 7, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 20, 'B', true);
        $pdf->Ln(5);

        $pdf->MultiCell(90, 7, "", "LT", 'L', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(90, 7, "Receptor", "LRTB", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(90, 7, "", "LR", 'L', 0, 0, '', '', true, 0, false, true, 15, 'B', true);
        $pdf->MultiCell(90, 7, "", "LR", 'L', 0, 1, '', '', true, 0, false, true, 15, 'B', true);

        $pdf->MultiCell(90, 7, "Firma Resp asignación: " . $arr_datos_bien['quien_entrego'], "LRB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);
        $pdf->MultiCell(90, 7, "Firma Receptor: " . $arr_datos_bien['quien_recibe'], "RB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);

        $filename = "asignacion_B" . $idBien . "-C" . $idMovimiento;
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

//-----------------------------------------------------------------------------------------------------
    #[Route('/pdfCese/{idBien}/{idMovimiento}/{respCese}', name: 'app_pdfAsignacion_cese', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function pdfAsignacionCese(Request $request, $idBien, $idMovimiento, $respCese, EntityManagerInterface $entityManager): Response {
        //public function pdfAsignacion(Request $request,int $idBien,EntityManagerInterface $entityManager) {
        //obterner datos del bien
        //  $bien=getDatosBien($idBien);
        $bienDatos = $entityManager->getRepository(Bien::class)->find($idBien);

        $datosBien = new ObtenerDatosBien($entityManager);

        $arr_datos_bien = $datosBien->getDatosBien($idBien, $idMovimiento);
        /* echo "<pre>";
          print_r($arr_datos_bien);
          echo "</pre>"; */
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
        $pdf->MultiCell(180, 6, "BI-02 [CESE-ASIGNACION] ", 0, 'R', 0, 1, '', '', true);
        $pdf->Ln(4);

        $pdf->SetFont('helvetica', 'B', 11);

//para alinear middle 
//$pdf->MultiCell(90, 15, 'teszt', '1', 'C', false, 1, 1, true, 0, false, true, 15,  'M', true);
        $pdf->MultiCell(90, 15, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], 1, '', 0, 0, '', '', true, 0, false, true, 15, 'M', true);
        $pdf->MultiCell(90, 15, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], 1, 'R', 0, 1, '', '', true, 0, false, true, 15, 'M', true);
        $pdf->Ln(10);

        $pdf->MultiCell(180, 6, "CESE ASIGNACION BIEN DE USO", 'LRBT', 'C', 0, 1, '', '', true);
        $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->SetFont('helvetica', '', 11);
        $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 6, $arr_datos_bien['oficina'], "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $respCese, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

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
        $textoDetalle = "                  Nro Serie: " . $arr_datos_bien['nroserie'] . "   Nro Imei: " . $arr_datos_bien['nroimei'] . " Nro Sari: " . $arr_datos_bien['nrosari'];
        $pdf->MultiCell(180, 7, $textoDetalle, "RL", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 7, "                    Detalles: " . $arr_datos_bien['detalle'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 7, "          Observaciones: Cese de asignación", "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, $arr_datos_bien['motivo'], "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(40, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 7, "_______________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(180, 7, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 20, 'B', true);
        $pdf->Ln(5);

        $pdf->MultiCell(90, 7, "", "LT", 'L', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(90, 7, "Quien cesa asignación", "LRTB", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(90, 7, "", "LR", 'L', 0, 0, '', '', true, 0, false, true, 15, 'B', true);
        $pdf->MultiCell(90, 7, "Nombre y Apellido:.................................................", "R", 'L', 0, 1, '', '', true, 0, false, true, 15, 'B', true);

        $pdf->MultiCell(180, 7, "Firma y Aclaracion - Persona que recepciona", "RB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);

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

//----------------------------------------------------------------------------------------------------------
    #[Route('/pdfCeseVar/{idBien}/{idMovimiento}/{respCese}/{resp2}', name: 'app_pdfAsignacion_var', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function pdfAsignacionVar(Request $request, $idBien, $idMovimiento, $respCese, $resp2, EntityManagerInterface $entityManager): Response {
        //public function pdfAsignacion(Request $request,int $idBien,EntityManagerInterface $entityManager) {
        //obterner datos del bien
        //  $bien=getDatosBien($idBien);
        $bienDatos = $entityManager->getRepository(Bien::class)->find($idBien);

        $datosBien = new ObtenerDatosBien($entityManager);

        $arr_datos_bien = $datosBien->getDatosBien($idBien, $idMovimiento);

        //obtener ultimo movimiento del bien y datos del movimiento
        $pdf = new Reportes('P');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);
        $pdf->Ln(6);

        $pdf->SetFont('helvetica', 'B', 12);
        $pdf->MultiCell(180, 6, "BI-02 [CESE-ASIGNACION] ", 0, 'R', 0, 1, '', '', true);
        $pdf->Ln(4);

        $pdf->SetFont('helvetica', 'B', 11);

//para alinear middle 

        $pdf->MultiCell(90, 15, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], 1, '', 0, 0, '', '', true, 0, false, true, 15, 'M', true);
        $pdf->MultiCell(90, 15, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], 1, 'R', 0, 1, '', '', true, 0, false, true, 15, 'M', true);
        $pdf->Ln(10);

        $pdf->MultiCell(180, 6, "CESE ASIGNACION BIEN DE USO/INFORMATICO", 'LRBT', 'C', 0, 1, '', '', true);
        $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->SetFont('helvetica', '', 11);
        $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 6, $arr_datos_bien['oficina'], "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $respCese, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->SetFont('helvetica', 'B', 11);
        $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->SetFont('helvetica', '', 11);
        $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 6, $arr_datos_bien['oficina'], "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $resp2, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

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
        $pdf->MultiCell(140, 7, $arr_datos_bien['motivo'], "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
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
    #[Route('/pdfPorDupli/{idBien}/{idMovimiento}', name: 'app_pdfAsignacion_porDupli', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function pdfAsignacionPorDupli(Request $request, $idBien, $idMovimiento, EntityManagerInterface $entityManager): Response {
        //public function pdfAsignacion(Request $request,int $idBien,EntityManagerInterface $entityManager) {
        //obterner datos del bien

        $datosBien = new ObtenerDatosBien($entityManager);

        $arr_datos_bien = $datosBien->getDatosBien($idBien, $idMovimiento);
        $bien = $entityManager->getRepository(Bien::class)->find($idBien);
        $tipo = $entityManager->getRepository(Tipo::class)->find(($bien->getRamaIdRama())->getTipoIdTipo());
        /*    echo "<pre>";
          print_r($arr_datos_bien);
          echo "</pre>";
          die(); */
        /* busco usuarios asignados para mostrar */
        if (isset($arr_datos_bien['usuarios'])) {
            $listaUsuarios = "";
            for ($i = 0; $i < count($arr_datos_bien['usuarios']); $i++) {
                $listaUsuarios .= $arr_datos_bien['usuarios'][$i] . ", ";
            }
        }
        //   echo $listaUsuarios;die();
        //obtener ultimo movimiento del bien y datos del movimiento
        $pdf = new Reportes('P');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);
        //$pdf->SetMargins(10, 10, 10, false); // set the margins 
        $pdf->SetFont('helvetica', 'I', 7);
        $fechaGen = new \Datetime("now");

        $pdf->MultiCell(90, 6, "Fecha generación. " . $fechaGen->format('d-m-Y H:i:s'), 0, 'L', 0, 0, '', '', true);
        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(90, 6, $tipo->getClasificacion() . "-02 [ASIGNACION] ", 0, 'R', 0, 1, '', '', true);
        //      $pdf->Ln(0.5);

        $pdf->SetFont('helvetica', 'B', 8);

//para alinear middle 
//$pdf->MultiCell(90, 15, 'teszt', '1', 'C', false, 1, 1, true, 0, false, true, 15,  'M', true);
        $pdf->MultiCell(90, 8, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], 1, '', 0, 0, '', '', true, 0, false, true, 8, 'M', true);
        $pdf->MultiCell(90, 8, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], 1, 'R', 0, 1, '', '', true, 0, false, true, 8, 'M', true);
        //  $pdf->Ln(1);

        $pdf->MultiCell(180, 6, "ASIGNACIÓN " . $tipo->getClasificacion(), 'LRBT', 'C', 0, 1, '', '', true);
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
        $pdf->MultiCell(180, 6, "Datos del BI: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 8, 'B', true);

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
        $pdf->MultiCell(180, 7, "Observaciones: " . $arr_datos_bien['observacion'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        if (isset($listaUsuarios)) {
            $pdf->MultiCell(40, 7, "Usuarios asignados ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(140, 7, $listaUsuarios, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        } else {
            $pdf->MultiCell(20, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(160, 7, "____________________________________________________________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        }
        $pdf->MultiCell(180, 7, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(90, 7, "", "LT", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(90, 7, "", "LRT", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(90, 3, "", "LR", 'L', 0, 0, '', '', true, 0, false, true, 3, 'B', true);
        $pdf->MultiCell(90, 3, "", "LR", 'L', 0, 1, '', '', true, 0, false, true, 3, 'B', true);

        $pdf->MultiCell(90, 7, "Firma Resp asignación: " . $arr_datos_bien['quien_entrego'], "LRB", 'C', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(90, 7, "Firma Receptor: " . $arr_datos_bien['quien_recibe'], "RB", 'C', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->SetFont('helvetica', 'I', 7);
        $pdf->MultiCell(180, 5, "Original para el usuario", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 5, 'B', true);

        //*************DUPLICADO****************
        $image_file0 = 'img/tijera1.jpg';
        $pdf->MultiCell(180, 4, "_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _", "", '', 0, 1, '', '', true, 0, false, true, 5, 'B', true);
        $pdf->Image($image_file0, 5, 147, '', 7, 'JPG', '', 'T', true, 75, '', false, false, 0, false, false, false);
        $pdf->Ln();

        $image_file = 'img/gob-santafe.png';
        //$image_file = 'img/logo_migyd.png';
        //$pdf->Ln(55);
        $pdf->Image($image_file, 15, 153, '', 10, 'PNG', '', 'T', true, 300, '', false, false, 0, false, false, false);
        $pdf->Ln();

        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(180, 6, $tipo->getClasificacion() . "-02 [ASIGNACION] ", 0, 'R', 0, 1, '', '', true);
        //       $pdf->Ln(0.5);

        $pdf->SetFont('helvetica', 'B', 8);

//para alinear middle 
//$pdf->MultiCell(90, 15, 'teszt', '1', 'C', false, 1, 1, true, 0, false, true, 15,  'M', true);
        $pdf->MultiCell(90, 7, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], 1, '', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->MultiCell(90, 7, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], 1, 'R', 0, 1, '', '', true, 0, false, true, 7, 'M', true);
        //  $pdf->Ln(1);

        $pdf->MultiCell(180, 6, "ASIGNACIÓN " . $tipo->getClasificacion(), 'LRBT', 'C', 0, 1, '', '', true);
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
        $pdf->MultiCell(180, 6, "Datos del BI: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 8, 'B', true);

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
        $pdf->MultiCell(180, 7, "Observaciones: " . $arr_datos_bien['observacion'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        if (isset($listaUsuarios)) {
            $pdf->MultiCell(40, 7, "Usuarios asignados ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(140, 7, $listaUsuarios, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        } else {
            $pdf->MultiCell(20, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(160, 7, "____________________________________________________________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        }
        $pdf->MultiCell(180, 7, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 8, 'B', true);

        $pdf->MultiCell(90, 7, "", "LT", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(90, 7, "", "LRT", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(90, 3, "", "LR", 'L', 0, 0, '', '', true, 0, false, true, 3, 'B', true);
        $pdf->MultiCell(90, 3, "", "LR", 'L', 0, 1, '', '', true, 0, false, true, 3, 'B', true);

        $pdf->MultiCell(90, 7, "Firma Resp asignación: " . $arr_datos_bien['quien_entrego'], "LRB", 'C', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(90, 7, "Firma Receptor: " . $arr_datos_bien['quien_recibe'], "RB", 'C', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->SetFont('helvetica', 'I', 7);
        $pdf->MultiCell(180, 4, "Duplicado para informática", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 4, 'B', true);

        $filename = "asignacion_B" . $idBien . "-C" . $idMovimiento;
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
    #[Route('/pdfCeseVarPorDupli/{idBien}/{idMovimiento}/{respCese}/{resp2}', name: 'app_pdfAsignacion_varPorDupli', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function pdfAsignacionVarPorDupli(Request $request, $idBien, $idMovimiento, $respCese, $resp2, EntityManagerInterface $entityManager): Response {
        //public function pdfAsignacion(Request $request,int $idBien,EntityManagerInterface $entityManager) {
        //obterner datos del bien
        //  $bien=getDatosBien($idBien);
        $bienDatos = $entityManager->getRepository(Bien::class)->find($idBien);

        $datosBien = new ObtenerDatosBien($entityManager);

        $arr_datos_bien = $datosBien->getDatosBien($idBien, $idMovimiento);
        $bien = $entityManager->getRepository(Bien::class)->find($idBien);
        $tipo = $entityManager->getRepository(Tipo::class)->find(($bien->getRamaIdRama())->getTipoIdTipo());

        //obtener ultimo movimiento del bien y datos del movimiento
        $pdf = new Reportes('P');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);

        $pdf->SetFont('helvetica', 'I', 7);
        $fechaGen = new \Datetime("now");
        //$pdf->SetFont('helvetica', 'B', 12);
        $pdf->MultiCell(90, 6, "Fecha generación. " . $fechaGen->format('d-m-Y H:i:s'), 0, 'L', 0, 0, '', '', true);

        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(90, 6, $tipo->getClasificacion() . "-02 [CESE-ASIGNACION] ", 0, 'R', 0, 1, '', '', true);

        $pdf->SetFont('helvetica', 'B', 8);

        $pdf->MultiCell(90, 7, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], 1, '', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->MultiCell(90, 7, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], 1, 'R', 0, 1, '', '', true, 0, false, true, 7, 'M', true);

        $pdf->MultiCell(180, 6, "CESE ASIGNACION " . $tipo->getClasificacion(), 'LRBT', 'C', 0, 1, '', '', true);
        $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);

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
        $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);

        $pdf->SetFont('helvetica', '', 8);
        $pdf->MultiCell(40, 7, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['oficina'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(35, 7, "Ubicación: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(55, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Responsable Superior: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $resp2, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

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
        //$pdf->MultiCell(160, 5, "____________________________________________________________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 5, 'B', true);
        $pdf->MultiCell(180, 3, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 3, 'B', true);

        $pdf->MultiCell(180, 12, "Firma y Aclaracion - Persona que recepciona", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 12, 'B', true);
        $pdf->SetFont('helvetica', 'I', 7);
        $pdf->MultiCell(180, 5, "Original para el usuario", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 5, 'B', true);

//***************DUPLICADO******************//

        $image_file0 = 'img/tijera1.jpg';
        $pdf->MultiCell(180, 5, "_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _", "", '', 0, 1, '', '', true, 0, false, true, 5, 'B', true);
        $pdf->Image($image_file0, 6, 150, '', 7, 'JPG', '', 'T', true, 75, '', false, false, 0, false, false, false);
        $pdf->Ln();
        $image_file = 'img/gob-santafe.png';

        $pdf->Image($image_file, 15, 156, '', 10, 'PNG', '', 'T', true, 300, '', false, false, 0, false, false, false);
        $pdf->Ln();

        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(180, 6, $tipo->getClasificacion() . "-02 [CESE-ASIGNACION] ", 0, 'R', 0, 1, '', '', true);

        $pdf->SetFont('helvetica', 'B', 8);

        $pdf->MultiCell(90, 7, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], 1, '', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->MultiCell(90, 7, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], 1, 'R', 0, 1, '', '', true, 0, false, true, 7, 'M', true);

        $pdf->MultiCell(180, 6, "CESE ASIGNACION " . $tipo->getClasificacion(), 'LRBT', 'C', 0, 1, '', '', true);
        $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);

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
        $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);

        $pdf->SetFont('helvetica', '', 8);
        $pdf->MultiCell(40, 7, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['oficina'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(35, 7, "Ubicación: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(55, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Responsable Superior: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $resp2, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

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
        //$pdf->MultiCell(160, 5, "____________________________________________________________________________________________________________", "R", 'L', 0, 1, '', '', true, 0, false, true, 5, 'B', true);
        $pdf->MultiCell(180, 3, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 3, 'B', true);

        $pdf->MultiCell(180, 12, "Firma y Aclaracion - Persona que recepciona", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 12, 'B', true);
        $pdf->SetFont('helvetica', 'I', 7);
        $pdf->MultiCell(180, 5, "Duplicado para informática", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 5, 'B', true);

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

    //---------------------------------------------------------------------------------------------------
    #[Route('/pdfCesePorDupli/{idBien}/{idMovimiento}/{respCese}', name: 'app_pdfAsignacion_cesePorDupli', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function pdfAsignacionCesePorDupli(Request $request, $idBien, $idMovimiento, $respCese, EntityManagerInterface $entityManager): Response {

        $datosBien = new ObtenerDatosBien($entityManager);

        $arr_datos_bien = $datosBien->getDatosBien($idBien, $idMovimiento);
        $bien = $entityManager->getRepository(Bien::class)->find($idBien);
        $tipo = $entityManager->getRepository(Tipo::class)->find(($bien->getRamaIdRama())->getTipoIdTipo());
        /* echo "<pre>";
          print_r($arr_datos_bien);
          echo "</pre>"; */
        //obtener ultimo movimiento del bien y datos del movimiento
        $pdf = new Reportes('P');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);

        // limpiar el buffer de datos
        //   $filename = 'alta.pdf';
        // $cache_dir = $this->getParameter('kernel.cache_dir');
        //$file = $cache_dir. DIRECTORY_SEPARATOR .$filename;
        //$file = tempnam($cache_dir, 'reporte_bien');

        $pdf->SetFont('helvetica', 'I', 7);
        $fechaGen = new \Datetime("now");

        $pdf->MultiCell(90, 6, "Fecha generación. " . $fechaGen->format('d-m-Y H:i:s'), 0, 'L', 0, 0, '', '', true);
        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(90, 6, $tipo->getClasificacion() . "-02 [CESE-ASIGNACION] ", 0, 'R', 0, 1, '', '', true);

        $pdf->SetFont('helvetica', 'B', 8);

//para alinear middle 
//$pdf->MultiCell(90, 15, 'teszt', '1', 'C', false, 1, 1, true, 0, false, true, 15,  'M', true);
        $pdf->MultiCell(90, 7, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], 1, '', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->MultiCell(90, 7, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], 1, 'R', 0, 1, '', '', true, 0, false, true, 7, 'M', true);

        $pdf->MultiCell(180, 6, "CESE ASIGNACION " . $tipo->getClasificacion(), 'LRBT', 'C', 0, 1, '', '', true);
        $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);

        $pdf->SetFont('helvetica', '', 8);
        $pdf->MultiCell(20, 7, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(70, 7, $arr_datos_bien['oficina'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(35, 7, "Ubicación: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(55, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(160, 7, $respCese, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(160, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(180, 6, "Datos del BI: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);

        $pdf->SetFont('helvetica', '', 8);
        $pdf->MultiCell(20, 7, "Código: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(20, 7, $arr_datos_bien['codigo'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Descripción: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['descripcion'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Marca-Modelo: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['marca'] . " / " . $arr_datos_bien['modelo'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $textoDetalle = "         Nro Serie: " . $arr_datos_bien['nroserie'] . "                  Nro Imei: " . $arr_datos_bien['nroimei'] . "             Nro Sari: " . $arr_datos_bien['nrosari'];

        $pdf->MultiCell(180, 7, $textoDetalle, "RL", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 7, "           Detalles: " . $arr_datos_bien['detalle'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 7, "Observaciones: Cese de asignación", "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 3, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 3, 'B', true);

        $pdf->MultiCell(180, 20, "Firma y Aclaracion - Persona que recepciona", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 20, 'B', true);

        $pdf->SetFont('helvetica', 'I', 7);
        $pdf->MultiCell(180, 3, "Original para el usuario", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 3, 'B', true);

        //***************DUPLICADO******************//
        $image_file0 = 'img/tijera1.jpg';
        $pdf->Ln();
        $pdf->MultiCell(180, 5, "_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _", "", '', 0, 1, '', '', true, 0, false, true, 5, 'B', true);
        $pdf->Image($image_file0, 6, 139, '', 7, 'JPG', '', 'T', true, 75, '', false, false, 0, false, false, false);
        $pdf->Ln();
        //$image_file = 'img/gob-santafe.png';
        $image_file = 'img/logo_migyd.png';
        $pdf->Image($image_file, 15, 148, '', 10, 'PNG', '', 'T', true, 300, '', false, false, 0, false, false, false);
        $pdf->Ln();

        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(180, 6, "BI-02 [CESE-ASIGNACION] ", 0, 'R', 0, 1, '', '', true);

        $pdf->SetFont('helvetica', 'B', 8);

//para alinear middle 
//$pdf->MultiCell(90, 15, 'teszt', '1', 'C', false, 1, 1, true, 0, false, true, 15,  'M', true);
        $pdf->MultiCell(90, 7, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], 1, '', 0, 0, '', '', true, 0, false, true, 7, 'M', true);
        $pdf->MultiCell(90, 7, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], 1, 'R', 0, 1, '', '', true, 0, false, true, 7, 'M', true);

        $pdf->MultiCell(180, 6, "CESE ASIGNACION " . $tipo->getClasificacion(), 'LRBT', 'C', 0, 1, '', '', true);
        $pdf->MultiCell(180, 6, "Deja de ser responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);

        $pdf->SetFont('helvetica', '', 8);
        $pdf->MultiCell(20, 7, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(70, 7, $arr_datos_bien['oficina'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(35, 7, "Ubicación: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(55, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(160, 7, $respCese, "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Área: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(160, 7, $arr_datos_bien['area'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->SetFont('helvetica', 'B', 8);
        $pdf->MultiCell(180, 6, "Datos del BI: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 6, 'B', true);

        $pdf->SetFont('helvetica', '', 8);
        $pdf->MultiCell(20, 7, "Código: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(20, 7, $arr_datos_bien['codigo'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Descripción: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['descripcion'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(20, 7, "Marca-Modelo: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(50, 7, $arr_datos_bien['marca'] . " / " . $arr_datos_bien['modelo'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $textoDetalle = "         Nro Serie: " . $arr_datos_bien['nroserie'] . "                  Nro Imei: " . $arr_datos_bien['nroimei'] . "             Nro Sari: " . $arr_datos_bien['nrosari'];

        $pdf->MultiCell(180, 7, $textoDetalle, "RL", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 7, "           Detalles: " . $arr_datos_bien['detalle'], "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(180, 7, "Observaciones: Cese de asignación", "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(180, 3, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 3, 'B', true);

        $pdf->MultiCell(180, 20, "Firma y Aclaracion - Persona que recepciona", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 20, 'B', true);

        $pdf->SetFont('helvetica', 'I', 7);
        $pdf->MultiCell(180, 3, "Duplicado para informática", "LRB", 'C', 0, 1, '', '', true, 0, false, true, 3, 'B', true);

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

//-----------------------------------------------------------------------------------------------------
}
