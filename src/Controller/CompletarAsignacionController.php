<?php

namespace App\Controller;

use App\Entity\Bien;
use App\Entity\Tipo;
use App\Entity\Rama;
use App\Entity\Asignacion;
use App\Entity\Responsable;
use App\Entity\TipoMovimiento;
use App\Entity\Movimiento;
use App\Entity\Oficina;
use App\Entity\Ubicacion;
use App\Entity\Usuario;
use App\Service\ObtenerDatosMovimiento;
use App\Report\Reportes;
use App\Form\CompletarAsignacionType;
use App\Form\UsuarioType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;
use Symfony\Component\HttpFoundation\JsonResponse;

#[Route('/completarasignacion')]
class CompletarAsignacionController extends AbstractController {

    #[Route('/completar', name: 'app_completarasignacion_completar', methods: ['GET', 'POST'])]
    public function completar(Request $request, EntityManagerInterface $entityManager): Response {

        $session = $request->getSession();

        $asignacion = new Asignacion();
        $form = $this->createForm(CompletarAsignacionType::class, $asignacion);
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
            $idMovimiento = $request->request->get('idAsignacion');
            $movimiento = $entityManager->getRepository(Movimiento::class)->find($idMovimiento);
            $asignacion = $entityManager->getRepository(Asignacion::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));
            if ($asignacion) {
                foreach ($asignacion as $unaAsignacion) {
                    $asignacion_up = $entityManager->getRepository(Asignacion::class)->find($unaAsignacion->getIdasignacion());
                }
                $asignacion_up->setApenomReceptorFirmante($data['completar_asignacion']['apenomReceptorFirmante']);

                $entityManager->persist($asignacion_up);
                $entityManager->flush();

                $mensaje_txt = 'Se completo la ASIGNACION correctamente';
                $session->getFlashBag()->add('aviso', $mensaje_txt);
            } else {
                $mensaje_txt = 'No se encontraron asignaciones para es bien';
                $session->getFlashBag()->add('error', $mensaje_txt);
            }
            return $this->redirectToRoute('app_completarasignacion_completar', [], Response::HTTP_SEE_OTHER);
            // return $this->redirectToRoute('app_pdfAsignacion', array('idBien' => $idBien[2]), Response::HTTP_SEE_OTHER);
            // return $this->pdfAsignacion($request,$idBien[2]);
        }
        return $this->render('asignacion/completarAsignacion.html.twig', array('form' => $form->createView()));
        /* return $this->renderForm('asignacion/new.html.twig', [
          'asignacion' => $asignacion,
          'form' => $form,
          'arr_usuario'=>$arr_usuario

          ]); */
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
    //#[Route('/ramas/tipo/{idTipo}', name: 'app_ramas_de_tipo', methods: ['GET'], requirements:['idTipo'=>'\d+'])]

    #[Route('/ubicacion/{idOficina}', name: 'app_completarasignacion_ubicacion_oficina', methods: ['GET'], requirements: ['idOficina' => '\d+'])]
    public function ubicacionOficina(Request $request, $idOficina, EntityManagerInterface $entityManager): Response {

        $oficina = $entityManager->getRepository(Oficina::class)->find($idOficina);

        $ubicacion = $entityManager->getRepository(Ubicacion::class)->find($oficina->getUbicacionIdUbicacion());

        $ubicacion_text = $ubicacion->getCalle() . " " . $ubicacion->getNro();

        return new JsonResponse($ubicacion_text);
    }

// -------------------------------------------------------------------

    #[Route('/dni/{idResponsable}', name: 'app_completarasignacion_dni_responsable', methods: ['GET'], requirements: ['idResponsable' => '\d+'])]
    public function dniResponsable(Request $request, $idResponsable, EntityManagerInterface $entityManager): Response {

        $responsable = $entityManager->getRepository(Responsable::class)->find($idResponsable);

        $responsable_dni = $responsable->getDni();

        return new JsonResponse($responsable_dni);
    }

    // -------------------------------------------------------------------    
    #[Route('/buscacomprobante/{idMovimiento}', name: 'app_completarasignacion_busca_comprobante', methods: ['GET'], requirements: ['idMovimiento' => '\d+'])]
    public function buscaComprobante(Request $request, $idMovimiento, EntityManagerInterface $entityManager): Response {

        $movimiento = $entityManager->getRepository(Movimiento::class)->find($idMovimiento);

        if (isset($movimiento)) {
            //$dato=$movimiento->getIdMovimiento();

            $datosMovimiento = new ObtenerDatosMovimiento($entityManager);

            $arr_datos_movimiento = $datosMovimiento->getDatosMovimiento($movimiento->getIdMovimiento());

            $dato = $arr_datos_movimiento;
        }

        return new JsonResponse($dato);
    }

// -------------------------------------------------------------------
    #[Route('/pdf/{idBien}', name: 'app_completarasignacion_pdfAsignacion', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function pdfAsignacion(Request $request, $idBien, EntityManagerInterface $entityManager): Response {
        //public function pdfAsignacion(Request $request,int $idBien,EntityManagerInterface $entityManager) {
        //obterner datos del bien
        //  $bien=getDatosBien($idBien);
        $datosBien = new ObtenerDatosBien($entityManager);

        $arr_datos_bien = $datosBien->getDatosBien($idBien);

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
        $pdf->MultiCell(90, 15, "NRO COMPROBANTE: ...." . $arr_datos_bien['nro_comp'] . "....", 1, '', 0, 0, '', '', true, 0, false, true, 15, 'M', true);
        $pdf->MultiCell(90, 15, "FECHA: ...." . $arr_datos_bien['fecha_ultimo_mov'] . "....", 1, 'R', 0, 1, '', '', true, 0, false, true, 15, 'M', true);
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

        $pdf->MultiCell(40, 7, "Nro Serie: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(30, 7, $arr_datos_bien['nroserie'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(40, 7, "Nro Imei: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(15, 7, $arr_datos_bien['nroimei'], "", 'L', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(40, 7, "Nro Sari: ", "", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(15, 7, $arr_datos_bien['nrosari'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Detalles: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 7, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['detalle'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Observaciones: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['observacion'] . "", "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(40, 7, "", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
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
        $pdf->MultiCell(90, 7, "Receptor", "LRTB", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(90, 7, "", "LR", 'L', 0, 0, '', '', true, 0, false, true, 15, 'B', true);
        $pdf->MultiCell(90, 7, "Nombre y Apellido:.................................................", "R", 'L', 0, 1, '', '', true, 0, false, true, 15, 'B', true);

        $pdf->MultiCell(90, 7, "Firma y Aclaracion Resp Entrega", "LRB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);
        $pdf->MultiCell(90, 7, "Firma y Aclaracion Receptor", "RB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);

        $file = "asignacion_" . $idBien;
        ob_end_clean();
        $pdf->Output("$file.pdf", 'I');

        // genero una respuesta para la descarga del archivo
        $response = new BinaryFileResponse($file);
        $response->setContentDisposition(
                ResponseHeaderBag::DISPOSITION_ATTACHMENT,
                $filename
        );
        $response->deleteFileAfterSend(true);

        return $response;
    }

//----------------------------------------------------------------------------------
    #[Route('/agregarusuario/{idAsignacion}', name: 'app_agregar_usuario', methods: ['GET', 'POST'])]
    public function agregarUsuario(Request $request, $idAsignacion, EntityManagerInterface $entityManager): Response {

        $session = $request->getSession();
        $usuariocarga = $this->getUser()->getUsername();
        $userId = $this->getUser()->getId();

        $usuario = new Usuario();
        $form = $this->createForm(UsuarioType::class, $usuario);
        $form->handleRequest($request);

        $data = $request->request->all();

        $usuarios_all = $entityManager->getRepository(Usuario::class)->findBy(array('movimientoIdMovimiento' => $idAsignacion, 'fechaBaja' => null));
        if ($form->isSubmitted() && $form->isValid()) {

            $movimiento = $entityManager->getRepository(Movimiento::class)->find($idAsignacion);
            $usuario->setMovimientoIdMovimiento($movimiento);
            $entityManager->persist($usuario);
            $entityManager->flush();

            return $this->redirectToRoute('app_agregar_usuario', ['idAsignacion' => $idAsignacion], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('asignacion/new_usuario.html.twig', [
                    'usuario' => $usuario,
                    'idAsignacion' => $idAsignacion,
                    'usuarios_all' => $usuarios_all,
                    'form' => $form,
        ]);
    }

    //--------------------------------------------------------------------------

    #[Route('/eliminarUsuario/{idUsuario}', name: 'app_usuario_eliminar', methods: ['GET', 'POST'])]
    public function eliminarUsuario(Request $request, Usuario $usuario, EntityManagerInterface $entityManager): Response {

        //$id = $request->get('idFactura');
        // $programa->setFechaBaja(new \datetime());
        $idAsignacion = $usuario->getMovimientoIdMovimiento()->getIdMovimiento();
        $usuario->setFechaBaja(new \datetime());

        $entityManager->persist($usuario);
        $entityManager->flush();

        return $this->redirectToRoute('app_agregar_usuario', ['idAsignacion' => $idAsignacion], Response::HTTP_SEE_OTHER);
        //return $this->redirectToRoute('app_factura_', [], Response::HTTP_SEE_OTHER);        
    }

//-------------------------------------------------------------------------- 
}
