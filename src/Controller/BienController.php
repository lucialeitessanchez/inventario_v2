<?php

namespace App\Controller;

use App\Entity\Asignacion;
use App\Entity\CeseMovimiento;
use App\Entity\Bien;
use App\Entity\Rama;
use App\Entity\Tipo;
use App\Entity\User;
use App\Entity\TipoMovimiento;
use App\Entity\Oficina;
use App\Entity\Responsable;
use App\Entity\CabeceraFactura;
use App\Entity\Movimiento;
use App\Entity\Proveedor;
use App\Entity\TipoAdquisicion;
use App\Entity\ControlInventarioH;
use App\Entity\Ubicacion;
use App\Form\BienShowType;
use App\Form\BienType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

use App\Report\Reportes;
use Symfony\Component\HttpFoundation\JsonResponse;
use App\Service\ObtenerDatosBien; //el servicio que se utiliza para obetener los datos del bien
use DateTime;
use Doctrine\ORM\EntityManager;
use Doctrine\Persistence\ManagerRegistry;
use Symfony\Component\HttpFoundation\BinaryFileResponse;
use Symfony\Component\HttpFoundation\ResponseHeaderBag;
use TCPDF;
use Symfony\Component\HttpFoundation\RequestStack;
use Symfony\Component\HttpFoundation\Session\SessionInterface;
use Symfony\Component\HttpFoundation\Session\Flash\FlashBag;
use Symfony\Component\Routing\Generator\UrlGeneratorInterface;
//use function Symfony\Component\String\b;
use League\Csv\Writer;
use Symfony\Component\HttpFoundation\StreamedResponse;
use Endroid\QrCode\Builder\BuilderInterface;

#[Route('/bien')]
class BienController extends AbstractController {

    /**
     * Devuelve una cadena JSON con las ramas de los tipos con la identificación proporcionada.
     * 
     * @param Request $request
     * @return JsonResponse
     */
    //CAMBIO QUE PASE EL idProveedor seleccionado como parametro 17-10-22
    #[Route('/bien_list_facturas/{idProveedor}', name: 'bien_list_facturas', methods: ['GET', 'POST'], requirements: ['idProveedor' => '\d+'])]
    public function listFacturasOfProveedorAction(Request $request, $idProveedor): Response {
        // Obtener administrador de entidades y repositorio
        $em = $this->getDoctrine()->getManager();
        //   $facturasRepository = $em->getRepository(CabeceraFactura::class);
        //   $facturasProveedor = $em->getRepository(Proveedor::class); //tengo todos los objetos proveedor

        $proveedor = $em->getRepository(Proveedor::class)->find($idProveedor);

        $responseArray = array();
        //if($provedorEs->getOrganismoPublico()){ //si el proveedor es organismo publico, devuelve que es organismo publico
        if ($proveedor->getOrganismoPublico() == '1') { //si el proveedor es organismo publico, devuelve que es organismo publico
            $responseArray[] = array(
                "esOrganismoPublico" => $proveedor->getOrganismoPublico(),
            );
        } else { // si no es organismo publico, busca las facturas relacionadas, no importa que no tenga eso lo resuelve el js del front  
            // Busque las facturas que pertenecen al proveedor con el ID dado como parámetro GET "proveedorid"
            $facturas = $em->getRepository(CabeceraFactura::class)->findBy(array('proveedorIdProveedor' => $idProveedor));

            foreach ($facturas as $factura) {
                // $proveedor=$facturasProveedor->find($factura->getProveedorIdProveedor()); //buscos dentro de los objetos proveedor el que me coincide con el proveedor que tiene la factura

                $responseArray[] = array(
                    //"esOrganismoPublico" => $proveedor->isOrganismoPublico(), 
                    "esOrganismoPublico" => $proveedor->getOrganismoPublico(),
                    "id" => $factura->getIdCabeceraFactura(),
                    "name" => $factura->getNroFactura(),
                );
            }
        }
        // Matriz de retorno con estructura de las facturas de la identificación de proveedor proporcionada
        return new JsonResponse($responseArray);
//return new JsonResponse($proveedor->getOrganismoPublico());
    }

    /**
     * Devuelve una cadena JSON con las ramas de los tipos con la identificación proporcionada.
     * 
     * @param Request $request
     * @return JsonResponse
     */
    //CAMBIO QUE PASE EL idProveedor seleccionado como parametro 17-10-22
    #[Route('/getbien_list_facturas/{idProveedor}', name: 'bien_list_facturas_get', methods: ['GET', 'POST'], requirements: ['idProveedor' => '\d+'])]
    public function getListFacturasOfProveedorAction(Request $request, $idProveedor): Response {
        // Obtener administrador de entidades y repositorio
        $em = $this->getDoctrine()->getManager();

        $proveedor = $em->getRepository(Proveedor::class)->find($idProveedor);

        $responseArray = array();
        //if($provedorEs->getOrganismoPublico()){ //si el proveedor es organismo publico, devuelve que es organismo publico
        if ($proveedor->getOrganismoPublico() == '1') { //si el proveedor es organismo publico, devuelve que es organismo publico
            $responseArray[] = array(
                "esOrganismoPublico" => $proveedor->getOrganismoPublico(),
            );
        } else { // si no es organismo publico, busca las facturas relacionadas, no importa que no tenga eso lo resuelve el js del front  
            // Busque las facturas que pertenecen al proveedor con el ID dado como parámetro GET "proveedorid"
            $facturas = $em->getRepository(CabeceraFactura::class)->findBy(array('proveedorIdProveedor' => $idProveedor));

            foreach ($facturas as $factura) {
                // $proveedor=$facturasProveedor->find($factura->getProveedorIdProveedor()); //buscos dentro de los objetos proveedor el que me coincide con el proveedor que tiene la factura

                $responseArray[] = array(
                    //"esOrganismoPublico" => $proveedor->isOrganismoPublico(), 
                    "esOrganismoPublico" => $proveedor->getOrganismoPublico(),
                    "id" => $factura->getIdCabeceraFactura(),
                    "name" => $factura->getNroFactura(),
                );
            }
        }
        // Matriz de retorno con estructura de las facturas de la identificación de proveedor proporcionada
        return new JsonResponse($responseArray);
    }

    //-------------------------------------------------------------------------------------------------------------------------------   
    #[Route('/', name: 'app_bien_index', methods: ['GET'])]
    public function index(EntityManagerInterface $entityManager): Response {
        $user = $this->getUser();
        $oficina = $user->getOficina();
        $ubicaciones = $entityManager->getRepository(Ubicacion::class)->findAll();
        $oficinas = $entityManager->getRepository(Oficina::class)->findAll();

        $biens = $entityManager
                ->getRepository(Bien::class)
                ->findAll();

        if ($oficina == "Sectorial Informática" || $oficina == "Sectorial Informática - Anexo") { // si es de informatica que nos muestre todo
            return $this->render('bien/index.html.twig', [
                        'biens' => $biens,
                        'ubicaciones' => $ubicaciones,
                        'oficinas' => $oficinas,
            ]);
        } else {
            $tipos = $entityManager->getRepository(Tipo::class)->findAll();

            foreach ($biens as $bien) {
                $tipoBien = $bien->getRamaIdRama();
                foreach ($tipos as $tipo) { //si el tipo de bien no es BI lo agrega al listado
                    if (($tipoBien->getTipoIdTipo())->getIdTipo() == $tipo->getIdTipo() and ($tipo->getClasificacion() != "BI")) {
                        $bienesVarios[] = $bien;
                    }
                }
            }

            return $this->render('bien/index.html.twig', [
                        'biens' => $bienesVarios,
                        'ubicaciones' => $ubicaciones,
                        'oficinas' => $oficinas,
            ]);
        }
    }

//------------------------------------------------------------------------------------------------------------------------------

    function multipleAsignacion($responsable, $bienes, $responsableEntrega) {
        $entityManager = $this->getDoctrine()->getManager();
        $ceseM = $entityManager->getRepository(TipoMovimiento::class)->find(13);
        $asignacionM = $entityManager->getRepository(TipoMovimiento::class)->find(2);
        $oficina = $entityManager->getRepository(Oficina::class)->find($responsable->getOficinaIdOficina());

        //las entidades de ubicacion y la obtencion de su atributo id   
        $ubi = $entityManager->getRepository(Oficina::class)->find($responsable->getOficinaIdOficina());
        $ubicacionNueva = $ubi->getUbicacionIdUbicacion();
        $uNew = $ubicacionNueva->getIdUbicacion();

        $user = $this->getUser();

        // Generar un PDF con los datos actualizados
        $pdf = new TCPDF();
        $pdf->SetMargins(15, 15, 15);
        $pdf->AddPage();

        $pdf = new Reportes('P');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);
        $pdf->Ln(6);

        $pdf->SetFont('helvetica', 'B', 12);
        $pdf->MultiCell(180, 6, "BI-02 [ASIGNACION] ", 0, 'R', 0, 1, '', '', true);
        $pdf->Ln(4);

        $pdf->MultiCell(90, 15, " " . " ", 1, '', 0, 0, '', '', true, 0, false, true, 15, 'M', true);
        $pdf->MultiCell(90, 15, "FECHA: " . date("d/m/Y"), 1, 'R', 0, 1, '', '', true, 0, false, true, 15, 'M', true);
        $pdf->Ln(10);

        $pdf->MultiCell(180, 6, "ASIGNACIONES BIENES DE CAPITAL", 'LRBT', 'C', 0, 1, '', '', true);
        $pdf->MultiCell(180, 6, "Responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->SetFont('helvetica', '', 11);
        $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 6, $responsable->getOficinaIdOficina(), "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $ubicacionNueva->getCalle() . " " . $ubicacionNueva->getNro(), "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $responsable->getNombre(), "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        foreach ($bienes as $bien) {

            $uvieja = $entityManager->getRepository(Movimiento::class)->find($bien->getUltimoIdMovimiento());
            $ubicacionVieja = $uvieja->getUbicacionIdUbicacion();

            if ($uvieja->getResponsableIdResponsablePlanta() != $responsable) { //si el responsable actual es diferente al que lo quiere cambiar
                $fechaActual = new \DateTime();

                //aca tengo que buscar el movimiento antes de ser guardado y comparar lo que cambia
                $mov = $bien->getUltimoIdMovimiento();
                $movimientoLast = $entityManager->getRepository(Movimiento::class)->find($mov);

                //primero hago el cese
                $movimiento = new Movimiento();
                $movimiento->setTipoMovimientoIdtipoMovimiento($ceseM);
                $movimiento->setFechaMovimiento($fechaActual);
                $movimiento->setBienIdBien($bien);
                $movimiento->setOficinaIdOficina($oficina->getIdOficina());
                $movimiento->setEstadoBien("ACTIVO");
                $movimiento->setFechaAlta($bien->getFechaAlta());
                $movimiento->setObservacion("Cese por nueva asignacion");
                $movimiento->setUsuarioAlta($user->getUsername());
                $movimiento->setUbicacionIdUbicacion($ubicacionVieja); //ya tengo el id de la ubicacion


                $entityManager->persist($movimiento);
                $entityManager->flush();
                $movimientoC = $movimiento;

                //el movimiento de asignacion
                $movimiento = new Movimiento();
                $movimiento->setTipoMovimientoIdtipoMovimiento($asignacionM);
                $movimiento->setFechaMovimiento($fechaActual);
                $movimiento->setBienIdBien($bien);
                $movimiento->setOficinaIdOficina($oficina->getIdOficina());
                $movimiento->setEstadoBien("ACTIVO");
                $movimiento->setFechaAlta($bien->getFechaAlta());
                if ($responsable->isFuncionario()) {
                    $movimiento->setResponsableIdResponsableFunc($responsable);
                } else {
                    $movimiento->setResponsableIdResponsablePlanta($responsable);
                }
                $movimiento->setObservacion("Asignacion multiple");
                $movimiento->setUsuarioAlta($user->getUsername());
                $movimiento->setUbicacionIdUbicacion($uNew);
                $entityManager->persist($movimiento);
                $entityManager->flush();

                //la asignacion en la entidad
                $asignacion = new Asignacion();
                $asignacion->setFechaAsignacion($fechaActual);
                $asignacion->setMovimientoIdMovimiento($movimiento);
                $asignacion->setApenomQuienEntrego($responsableEntrega);
                $asignacion->setObservacion("Asignacion Multiple");
                $entityManager->persist($asignacion);
                $entityManager->flush();

                $idMovimiento = $movimiento->getIdMovimiento();
                $tipo = $entityManager->getRepository(Tipo::class)->find(($bien->getRamaIdRama())->getTipoIdTipo());

                // Agregar los datos de los bienes al PDF     
                $pdf->SetFont('helvetica', 'B', 12);
                $pdf->MultiCell(180, 6, "Datos del " . $tipo->getClasificacion() . ": ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

                $pdf->SetFont('helvetica', '', 11);
                $pdf->MultiCell(40, 7, "Código: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(140, 7, $bien->getCodigo(), "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

                $pdf->MultiCell(40, 7, "Descripción: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(140, 7, $tipo->getNombreTipo() . " " . $bien->getRamaIdRama(), "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

                $pdf->MultiCell(40, 7, "Marca - Modelo: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(140, 7, $bien->getMarca() . " " . $bien->getModelo(), "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

                $pdf->MultiCell(40, 7, "Nro Comprobante: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(140, 7, $idMovimiento . " " . $bien->getModelo(), "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

                if ($tipo->getClasificacion() == "BI") { //si es bi tiene todos estos datos o no 
                    if ($bien->getNroSerie()) {
                        $pdf->MultiCell(40, 7, "Nro Serie: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                        $pdf->MultiCell(140, 7, $bien->getNroSerie(), "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
                    }
                    if ($bien->getNroSari()) {
                        $pdf->MultiCell(40, 7, "Nro Sari: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                        $pdf->MultiCell(140, 7, $bien->getNroSari(), "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
                    }
                    if ($bien->getNroImei()) {
                        $pdf->MultiCell(40, 7, "Nro Imei: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                        $pdf->MultiCell(140, 7, $bien->getNroImei(), "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
                    }
                }

                if ($pdf->GetY() > 250) { // Ajusta el valor 250 para que si se termina la pagina haga el salto y no se corte 
                    $pdf->AddPage();
                    $pdf->MultiCell(180, 6, "ASIGNACIONES BIENES DE CAPITAL", 'LRBT', 'C', 0, 1, '', '', true);
                    $pdf->Ln();
                }
            }

            //agrego movimiento de cese y datos del cese 
            $cese = new CeseMovimiento();
            $cese->setFechaCese($fechaActual);
            $cese->setObservacion("CESE MOVIMIENTO");
            $cese->setMovimientoIdMovimiento($movimientoC); // movimiento del cese del bien
            $cese->setMovimientoIdMovimientoCese($movimientoLast); //movimiento que cesa (el anterior)
            $cese->setMovimientoIdMovimientoNew($movimiento); //movimiento de la nueva asignacion
            $entityManager->persist($cese);
            $entityManager->flush();
        } //fin del for
        //firma y final del pdf
        $pdf->MultiCell(180, 7, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 20, 'B', true);
        $pdf->Ln(5);
        $pdf->MultiCell(90, 7, "", "LT", 'L', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(90, 7, "Receptor", "LRTB", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(90, 7, "", "LR", 'L', 0, 0, '', '', true, 0, false, true, 15, 'B', true);
        $pdf->MultiCell(90, 7, "Nombre y Apellido:.................................................", "R", 'L', 0, 1, '', '', true, 0, false, true, 15, 'B', true);

        $pdf->MultiCell(90, 7, "Firma y Aclaracion - " . $responsableEntrega, "LRB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);
        $pdf->MultiCell(90, 7, "Firma y Aclaracion Receptor", "RB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);
        // Generar el contenido del PDF
        $content = $pdf->Output('', 'S');

        $nombreArchivo = 'bienes_asignados.pdf';
        ob_end_clean();
        $pdf->Output("$nombreArchivo.pdf", 'I');
        // Devolver el nombre del archivo generado
        return $pdf;
    }

//--------------------------------------------------------------------------------
//listado de bienes que ya estan asignados 
    #[Route('/variosAsignacion', name: 'app_bien_asignacionVarios', methods: ['GET', 'POST'])]
    public function variosAsignacion(EntityManagerInterface $entityManager, Request $request, RequestStack $requestStack, SessionInterface $session): Response {
        $user = $this->getUser();
        $oficina = $user->getOficina();

        $ubicaciones = $entityManager->getRepository(Ubicacion::class)->findAll();
//------25-9-2023
        $oficinasSelect = $entityManager->getRepository(Oficina::class)
                ->findBy(array('fechaBaja' => null), array('nombreOficina' => 'ASC'));
        //->findAll();
        $responsablesSelect = $entityManager->getRepository(Responsable::class)
                ->findBy(array('fechaBaja' => null), array('nombre' => 'ASC'));
        //->findAll();
//-----------
// acceso a aquellos bienes donde el ultimoIdmovimiento sea del tipo movimiento 2, osea asignacion
        $biens = $entityManager->getRepository(Bien::class)->findAll();

        $bienesIds = $request->query->get('selected_biens');
//------25-9-2023
        //$responsableNombre = $request->query->get('responsable');
        $idResponsablePlanta = $request->query->get('idResponsablePlanta');

        $idResponsableFunc = $request->query->get('idResponsableFunc');
        $idOficinaNew = $request->query->get('idOficina');
//---------------
        $responsableEntrega = $request->query->get('respEntrega');

        //if ($bienesIds && $responsableNombre && $responsableEntrega) {

        if ($bienesIds && $idResponsablePlanta && $responsableEntrega && $idResponsableFunc && $idOficinaNew) {
            $bienes = $entityManager->getRepository(Bien::class)->findBy(['idBien' => $bienesIds]);
            //$responsable = $entityManager->getRepository(Responsable::class)->findOneBy(['nombre' => $responsableNombre]);
            $responsable = $entityManager->getRepository(Responsable::class)->find($idResponsablePlanta);
            $responsableFunc = $entityManager->getRepository(Responsable::class)->find($idResponsableFunc);
            $oficinaNew = $entityManager->getRepository(Oficina::class)->find($idOficinaNew);

            return $this->multipleAsignacionNew($responsable, $bienes, $responsableEntrega, $responsableFunc, $oficinaNew);
        }

        if ($oficina == "Sectorial Informática" || $oficina == "Sectorial Informática - Anexo") { // si es de informatica que nos muestre todo
            return $this->render('bien/index_asignados.html.twig', [
                        'biens' => $biens,
                        'ubicaciones' => $ubicaciones,
                        'oficinas' => $oficinasSelect,
                        'responsables' => $responsablesSelect,
                        'mensaje_txt' => $mensaje_txt ?? null,
            ]);
        } else {
            $tipos = $entityManager->getRepository(Tipo::class)->findAll();

            foreach ($biens as $bien) {
                $tipoBien = $bien->getRamaIdRama();
                foreach ($tipos as $tipo) { //si el tipo de bien no es BI lo agrega al listado
                    if (($tipoBien->getTipoIdTipo())->getIdTipo() == $tipo->getIdTipo() and ($tipo->getClasificacion() != "BI")) {
                        $bienesVarios[] = $bien;
                    }
                }
            }

            return $this->render('bien/index_asignados.html.twig', [
                        'biens' => $bienesVarios,
                        'ubicaciones' => $ubicaciones,
                        'oficinas' => $oficinasSelect,
                        'responsables' => $responsablesSelect,
                        'mensaje_txt' => $mensaje_txt ?? null,
            ]);
        }
    }

//--------------------------------------------------------------------------------

    /**
     * devuelve las ramas asociadas al tipo
     * 
     * @param Request $request Solicitud
     * @param EntityManagerInterface $entityManager Entity Manager
     * @param ManagerRegistry $doctrine 
     * 
     * @return Response Objeto JsonResponse
     */
    #[Route('/ramas/tipo/idTipo', name: 'app_ramas_de_tipo_get', methods: ['GET'])]
    public function getRamasTipo(Request $request, EntityManagerInterface $entityManager, ManagerRegistry $doctrine): Response {
        $idTipo = $request->get('idTipo');
        $ramas = $entityManager->getRepository(Rama::class)->findBy(['tipoIdTipo' => $idTipo]);
        return $this->json($ramas);
    }

    #[Route('/ramas/tipo/{idTipo}', name: 'app_ramas_de_tipo', methods: ['GET'], requirements: ['idTipo' => '\d+'])]
    public function ramasTipo(Request $request, $idTipo, EntityManagerInterface $entityManager, ManagerRegistry $doctrine): Response {
        $ramas = $entityManager->getRepository(Rama::class)->findBy(['tipoIdTipo' => $idTipo]);
        return $this->json($ramas);
    }

    //me devuelve el tipo segun la rama
    #[Route('/rama/tipo/{idRama}', name: 'app_tipo_rama', methods: ['GET'], requirements: ['idRama' => '\d+'])]
    public function tipoRama(Request $request, $idRama, EntityManagerInterface $entityManager, ManagerRegistry $doctrine): Response {

        $rama = $entityManager->getRepository(Rama::class)->find($idRama);
        $idT = $rama->getTipoIdTipo();
        $tipo = $entityManager->getRepository(Tipo::class)->find($idT);
        return $this->json($tipo);
    }

    /**
     * devuelve las ramas asociadas al tipo
     * 
     * @param Request $request Solicitud
     * @param EntityManagerInterface $entityManager Entity Manager
     * @param ManagerRegistry $doctrine 
     * 
     * @return Response Objeto JsonResponse
     */
    #[Route('/tipoAdq/{idTipoAdquisicion}', name: 'app_tipoAdq', methods: ['GET'], requirements: ['idTipoAdquisicion' => '\d+'])]
    public function tipoAquisicion(Request $request, $idTipoAdquisicion, EntityManagerInterface $entityManager, ManagerRegistry $doctrine): Response {
        $tipo = $entityManager->getRepository(TipoAdquisicion::class)->find($idTipoAdquisicion);
        return $this->json($tipo);
    }

    /**
     * devuelve las ramas asociadas al tipo
     * 
     * @param Request $request Solicitud
     * @param EntityManagerInterface $entityManager Entity Manager
     * @param ManagerRegistry $doctrine 
     * 
     * @return Response Objeto JsonResponse
     */
    #[Route('/tipoAdq2/idTipoAdquisicion', name: 'app_tipoAdq_get', methods: ['GET'])]
    public function tipoAquisicion2(Request $request, $idTipoAdquisicion, EntityManagerInterface $entityManager, ManagerRegistry $doctrine): Response {
        $idTipo = $request->get('idTipoAquisicion');
        $tipo = $entityManager->getRepository(TipoAdquisicion::class)->find($idTipoAdquisicion);
        return $this->json($tipo);
    }

//----------------------------------------------------------------
    #[Route('/new', name: 'app_bien_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response {

        $session = $request->getSession();
        $bien = new Bien();
        $form = $this->createForm(BienType::class, $bien);
        $form->handleRequest($request);

        $usuariocarga = $this->getUser()->getUsername();
        $userId = $this->getUser()->getId();
        //verifica que el usuario este como responsable
        $respoP = $entityManager->getRepository(Responsable::class)->findBy(array('user_id' => $userId));

        if (!$respoP) {
            $mensaje_txt = "No puede ejecutar la acción porque no figura en la lista de responsables, comuniquese con el administrador del sistema";
            $session->getFlashBag()->add('error', $mensaje_txt);

            //   return $this->redirectToRoute('app_bien_new', [], Response::HTTP_SEE_OTHER);
            return $this->render('/index.html.twig', [
            ]);
        }
        //$userOficinaId=$this->getUser()->getOficinaIdOficina();//oficina del usuario que esta cargando y que va a quedar como responsable del bien

        $data = $request->request->all(); //me traigo todo lo que esta en el form

        if ($form->isSubmitted() && $form->isValid()) { //si todo esta bien que vaya a imprimir
            //$bien->setCodigo(0);
            //   $bien->setUltimoIdMovimiento(1);
            $repository = $this->getDoctrine()->getRepository(Rama::class);
            $rame = $repository->find($bien->getRamaIdRama()); //guardo la entidad rama referenciada a ese bien
            $rama = intval($rame->getIdRama()); //transforme el id en un entero para poder guardarlo

            $repository2 = $this->getDoctrine()->getRepository(Tipo::class);
            $tipe = $repository2->find($rame->getTipoIdTipo()); //la rama tiene el tipo asociado, lo pido para obtener el tipo 
            $tipo = intval($tipe->getIdTipo());

            $fechaAlta = new \DateTime ();
            $fechaAdquisicion = new \DateTime($data['bien']['fechaAdquisicion']);
            //$idB = intval($bien->getIdBien());

            $bien->setFechaAdquisicion($fechaAdquisicion);
            $bien->setFechaAlta($fechaAlta);
            $codigo = ($tipo . "-" . $rama . "-" . 0);
            $bien->setCodigo($codigo);
            // $bien->setUltimoIdMovimiento(0);

            $user = $entityManager->getRepository(User::class)->find($userId);
            $bien->setIdUser($user);

            $entityManager->persist($bien);
            $entityManager->flush();

            $idB = $bien->getIdBien();

            //agrego movimiento
            $tipoMovimiento = $entityManager->getRepository(TipoMovimiento::class)->find(1); //busco porque se que el tipo es 1(alta) y le tengo que pasar un objeto al setMovimiento

            $fechaMovimiento = new \DateTime($data['bien']['fechaAdquisicion']);
            //$respoPlanta = $entityManager->getRepository(Responsable::class)->find(2); //idUser de la sesion
            // $respoPlanta = $entityManager->getRepository(Responsable::class)->find($userId); //idUser de la sesion

            /* busco en responsable el id de usuario que tenga asignado->o sea que todo usuario debe estar como responsable */
            //$respoPlanta = $entityManager->getRepository(Responsable::class)->findBy(array('user_id'=>$userId));
            foreach ($respoP as $value) {
                $respoPlanta = $entityManager->getRepository(Responsable::class)->find($value->getIdResponsable());
            }

            $idOficina = $respoPlanta->getOficinaIdOficina()->getIdOficina();
            var_dump($idOficina);
            //    die();
            $oficina = $entityManager->getRepository(Oficina::class)->find($idOficina);
            $idArea = $respoPlanta->getAreaIdArea()->getIdArea();

            $respoFunc = $entityManager->getRepository(Responsable::class)->findBy(array('areaIdArea' => $idArea, 'funcionario' => 1));
            foreach ($respoFunc as $respo) {
                $idRespoFunc = $respo->getIdResponsable();
            }
            $objRespofunc = $entityManager->getRepository(Responsable::class)->find($idRespoFunc);

            $movimiento = new Movimiento();
            $movimiento->setTipoMovimientoIdtipoMovimiento($tipoMovimiento);
            $movimiento->setEstadoBien('ACTIVO');
            $movimiento->setBienIdBien($bien);
            $movimiento->setOficinaIdOficina($idOficina); //buscar la oficina del usuario
            $movimiento->setUbicacionIdUbicacion($oficina->getUbicacionIdUbicacion()->getIdUbicacion());
            $movimiento->setFechaMovimiento($fechaMovimiento);
            $movimiento->setUsuarioAlta($usuariocarga);
            $movimiento->setFechaAlta(new \DateTime());
            $movimiento->setResponsableIdResponsablePlanta($respoPlanta);
            $movimiento->setResponsableIdResponsableFunc($objRespofunc); //BUSCAR RESPONSABLE DE AREA PARA ESE USUARIO
            $movimiento->setObservacion($data['bien']['observacion']);
            $entityManager->persist($movimiento);
            $entityManager->flush();

            $idMovimiento = $movimiento->getIdMovimiento();

            //actualizo ultimo movimiento en Bien y el codigo
            $bien_up = $entityManager->getRepository(Bien::class)->find($idB);
            $codigo = $tipo . "-" . $rama . "-" . $idB;

            //$bien_up->setUltimoIdMovimiento($idMovimiento);
            $bien_up->setUltimoIdMovimiento($movimiento);
            $bien_up->setCodigo($codigo);
            $entityManager->persist($bien_up);
            $entityManager->flush();

            $mensaje_txt = "Se guardó correctamente la ADQUISICIÓN con el Nro de Comprobante: <b>{$idMovimiento}</b> <a href='pdf/{$idB}/{$idMovimiento}' target='_blank'>Imprimir Comprobante</a> ";
            $session->getFlashBag()->add('aviso', $mensaje_txt);

            return $this->redirectToRoute('app_bien_new', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('bien/new.html.twig', [
                    'bien' => $bien,
                    'form' => $form,
        ]);
    }

//-----------------------------------------------------------------------------------------------------
#[Route('/{idBien}/show', name: 'app_bien_show', methods: ['GET'])]
public function show(Request $request, $idBien, EntityManagerInterface $entityManager): Response
{
    $session = $request->getSession();

    $bien = new Bien();
    $form = $this->createForm(BienShowType::class, $bien);
    $form->handleRequest($request);

    $datosBien = new ObtenerDatosBien($entityManager);
    $arr_datos_bien = $datosBien->getDatosBien($idBien, 0);

    $bienEntity = $entityManager->getRepository(Bien::class)->find($idBien);

    // HISTORIAL DE MOVIMIENTOS CON UBICACION
    $movimientos = $entityManager->getRepository(Movimiento::class)
        ->createQueryBuilder('m')
        ->leftJoin('App\Entity\Ubicacion', 'u', 'WITH', 'u.idUbicacion = m.ubicacionIdUbicacion')
        ->addSelect('u')
        ->where('m.bienIdBien = :bien')
        ->setParameter('bien', $bienEntity)
        ->orderBy('m.fechaMovimiento', 'DESC')
        ->getQuery()
        ->getResult();

    return $this->render('bien/show.html.twig', [
        'form' => $form->createView(),
        'bien' => $arr_datos_bien,
        'bienE' => $bienEntity,
        'movimientos' => $movimientos
    ]);
}
//------------------------------------------------------------------------------------------------------------
    #[Route('/sticker/{idBien}', name: 'app_sticker')]
    public function etiqueta(BuilderInterface $qrBuilder, UrlGeneratorInterface $router, Request $request, $idBien, EntityManagerInterface $em): Response {
        $bien = $em->getRepository(Bien::class)->find($idBien);
        $rama = $bien->getRamaIdRama();
        $tipo = $rama->getTipoIdTipo();
        //genero el QR
        $url = $router->generate('app_bien_show', ['idBien' => $idBien], UrlGeneratorInterface::ABSOLUTE_URL); //se arma la ruta con el id que recibe
        $result = $qrBuilder
                ->size(80)
                ->margin(20)
                ->data($url)
                ->build();
        $base64 = $result->getDataUri(); //aca  tengo la info del QR
        // Crear una instancia de TCPDF
        $pdf = new TCPDF();
        // Agregar una página
        $pdf->AddPage();
        // Definir la tabla para controlar la disposición
        $table = '<table style="width: 70%;"><tr>';
        $table .= '<td style="width: 40%;">' . '<img src="' . $base64 . '" />' . '</td>'; //el QR como imagen
        $table .= '<td style="width: 100%;">';
        $table .= '<p>' . '</p>';
        $table .= '<p>Código: ' . $bien->getCodigo() . '</p>';
        if (NULL == $bien->getDescripcionObservacion()) {
            $table .= '<p> Bien: '. $tipo->getNombreTipo() ." ". $rama->getRama()." ".
            'Descripción: ' . $bien->getNroSerie() . " " . $bien->getNroSari() . '</p>';
        } else {
            $table .= '<p> Bien: '. $tipo->getNombreTipo() ." ". $rama->getRama().
            'Descripción: ' . $bien->getDescripcionObservacion() . '</p>';
        }
        $table .= '</td>';
        $table .= '</tr></table>';

        $html = $table;
        $pdf->writeHTML($html);

        // Generar el PDF y almacenarlo en una variable
        $pdfOutput = $pdf->Output('etiqueta.pdf', 'S');

        // Retornar el PDF como respuesta
        $response = new Response($pdfOutput);
        $response->headers->set('Content-Type', 'application/pdf');
        $response->headers->set('Content-Disposition', 'inline; filename="etiqueta.pdf"');

        return $response;
    }

    #[Route('/etiquetas', name: 'app_sticker_varias')]
    public function etiquetasVarias(Request $request, EntityManagerInterface $entityManager, UrlGeneratorInterface $router, BuilderInterface $qrBuilder): Response {
        // Obtener los IDs de bienes seleccionados desde el formulario
        $bienesIds = $request->request->get('selected_biens');

        if ($bienesIds) {
            // Buscar los bienes seleccionados en la base de datos
            $bienes = $entityManager->getRepository(Bien::class)->findBy(['idBien' => $bienesIds]);

            // Crear una instancia de TCPDF
            $pdf = new TCPDF();
            $pdf->AddPage();
            $maxContentHeight = 250; // Altura máxima del contenido en la página actual

            foreach ($bienes as $bien) { // por cada bien debo crear un QR y descripcion
                $idBien = $bien->getIdBien();
                $rama = $bien->getRamaIdRama();
                $tipo = $rama->getTipoIdTipo();
                //genero el QR
                $url = $router->generate('app_bien_show', ['idBien' => $idBien], UrlGeneratorInterface::ABSOLUTE_URL); //se arma la ruta con el id que recibe
                $result = $qrBuilder
                        ->size(80)
                        ->margin(20)
                        ->data($url)
                        ->build();
                $base64 = $result->getDataUri(); //aca  tengo la info del QR
                // Obtener la altura del contenido actual en la página
                $currentContentHeight = $pdf->GetY();

                // Verificar si es necesario agregar una nueva página
                if ($currentContentHeight + 30 > $maxContentHeight) { // el 30 es el valor que calcula para hacer el salto
                    $pdf->AddPage();
                }

                // Definir la tabla para controlar la disposición
                $table = '<table style="width: 70%; border: 1px solid black; border-collapse: collapse; table-layout: fixed;"><tr>';
                $table .= '<td style="width: 40%;">' . '<img src="' . $base64 . '" />' . '</td>'; //el QR como imagen
                $table .= '<td style="width: 100%;">';
                $table .= '<p>' . '</p>';
                $table .= '<p>Código: ' . $bien->getCodigo() . '</p>';
                if (NULL == $bien->getDescripcionObservacion()) {
                    $table .= '<p> Bien: '. $tipo->getNombreTipo() . $rama->getRama().
                    'Descripción: ' . $bien->getNroSerie() . " " . $bien->getNroSari() . '</p>';
                } else {
                    $table .= '<p> Bien: '. $tipo->getNombreTipo() . $rama->getRama().
                    'Descripción: ' . $bien->getDescripcionObservacion() . '</p>';
                }
                $table .= '</td>';
                $table .= '</tr></table>';

                $html = $table;
                $pdf->writeHTML($html);
            }

            $pdfOutput = $pdf->Output('etiquetas.pdf', 'S');

            // Retornar el PDF como respuesta
            $response = new Response($pdfOutput);
            $response->headers->set('Content-Type', 'application/pdf');
            $response->headers->set('Content-Disposition', 'inline; filename="etiqueta.pdf"');

            return $response;
        }

        // Renderizar la página inicial si no se han seleccionado bienes
        $biens = $entityManager->getRepository(Bien::class)->findAll();
        $ubicaciones = $entityManager->getRepository(Ubicacion::class)->findAll();

        return $this->render('bien/etiquetas_varios.html.twig', [
                    'biens' => $biens,
                    'ubicaciones' => $ubicaciones,
        ]);
    }

// -------------------------------------------------------------------


    #[Route('/{idBien}/edit', name: 'app_bien_edit', methods: ['GET', 'POST'])]
    public function edit(Request $request, Bien $bien, EntityManagerInterface $entityManager): Response {

        $rama = $bien->getRamaIdRama();
        $tipo = $rama->getTipoIdTipo();
        $idTipo = $tipo->getIdTipo();

        $form = $this->createForm(BienType::class, $bien, ['tipo' => $tipo]); //le especifico al formulario el tipo que tiene que lo toma de la rama lo anterior definido en entity
        $form->handleRequest($request);
        $data = $request->request->get('form');

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->flush();

            return $this->redirectToRoute('app_bien_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('bien/edit.html.twig', [
                    'bien' => $bien,
                    'tipo' => $tipo,
                    'idTipo' => $idTipo,
                    'form' => $form,
        ]);
    }

// -------------------------------------------------------------------

    #[Route('/{idBien}/delete', name: 'app_bien_delete', methods: ['POST'])]
    public function delete(Request $request, Bien $bien, EntityManagerInterface $entityManager): Response {
        if ($this->getUser()->getUsername() == 'jimena lovaisa') {
            if ($this->isCsrfTokenValid('delete' . $bien->getIdBien(), $request->request->get('_token'))) {
                $entityManager->remove($bien);
                $entityManager->flush();
            }
        }
        return $this->redirectToRoute('app_bien_index', [], Response::HTTP_SEE_OTHER);
    }

// -------------------------------------------------------------------
    #[Route('/pdf/{idBien}/{idMovimiento}', name: 'app_pdfAdquisicion', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function pdfAdquisicion(Request $request, $idBien, $idMovimiento, EntityManagerInterface $entityManager): Response {
        //public function pdfAsignacion(Request $request,int $idBien,EntityManagerInterface $entityManager) {
        //obterner datos del bien  
        //  $bien=getDatosBien($idBien);
        $datosBien = new ObtenerDatosBien($entityManager);

        $arr_datos_bien = $datosBien->getDatosBien($idBien, $idMovimiento);

        //obtener ultimo movimiento del bien y datos del movimiento
        $pdf = new TCPDF();
        $pdf->SetMargins(15, 15, 15);
        $pdf->AddPage();

        $pdf = new Reportes('P');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);
        $pdf->Ln(6);

        // limpiar el buffer de datos
        $pdf->SetFont('helvetica', 'B', 12);
        $pdf->MultiCell(180, 6, "BI-01 [INGRESO] ", 0, 'R', 0, 1, '', '', true);
        $pdf->Ln(4);

        $pdf->SetFont('helvetica', 'B', 11);

//para alinear middle 
//$pdf->MultiCell(90, 15, 'teszt', '1', 'C', false, 1, 1, true, 0, false, true, 15,  'M', true);
        $pdf->MultiCell(90, 15, "NRO COMPROBANTE: " . $arr_datos_bien['nro_comp'], 1, '', 0, 0, '', '', true, 0, false, true, 15, 'M', true);
        $pdf->MultiCell(90, 15, "FECHA: " . $arr_datos_bien['fecha_ultimo_mov'], 1, 'R', 0, 1, '', '', true, 0, false, true, 15, 'M', true);
        $pdf->Ln(10);

        $pdf->MultiCell(180, 6, "CARGO BIENES DE CAPITAL", 'LRBT', 'C', 0, 1, '', '', true);
        $pdf->MultiCell(180, 6, "Responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->SetFont('helvetica', '', 11);
        $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 6, $arr_datos_bien['oficina'], "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['ubicacion'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['responsableplanta'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->SetFont('helvetica', 'B', 11);
        $pdf->MultiCell(180, 6, "Datos de Aquisición: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->SetFont('helvetica', '', 11);
        $pdf->MultiCell(40, 7, "Tipo adquisición: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['tipoAdquisicion_text'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Proveedor: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $arr_datos_bien['proveedor'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        if ($arr_datos_bien['nrofactura']) {
            $pdf->MultiCell(40, 7, "Nro Factura: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(140, 7, $arr_datos_bien['nrofactura'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
            $pdf->MultiCell(40, 7, "Importe: $", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(140, 7, $arr_datos_bien['importeFactura'], "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
        }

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
        $pdf->MultiCell(180, 7, "          Observaciones: ", "LR", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);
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
        $pdf->MultiCell(90, 7, "Nombre y Apellido:.................................................", "R", 'L', 0, 1, '', '', true, 0, false, true, 15, 'B', true);

        $pdf->MultiCell(90, 7, "Firma y Aclaracion Resp Ingreso", "LRB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);
        $pdf->MultiCell(90, 7, "Firma y Aclaracion Receptor", "RB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);

        $filename = "ingreso_B" . $idBien . "-C" . $idMovimiento;
        ob_end_clean();
        $pdf->Output("$filename.pdf", 'I');

        // genero una respuesta para la descarga del archivo
        $response = new BinaryFileResponse($filename);
        $response->setContentDisposition(
                ResponseHeaderBag::DISPOSITION_ATTACHMENT,
                $filename
        );
        $response->deleteFileAfterSend(true);

        return $response;
    }

// -------------------------------------------------------------------
    #[Route('/pdfFiltro', name: 'app_pdf_filtro', methods: ['GET', 'POST'])]
    public function pdfFiltro(Request $request, EntityManagerInterface $entityManager, ManagerRegistry $doctrine): Response {
        //arma el arreglo con los ids que tiene por parametro en el link
        $ids = explode(',', $request->query->get('ids'));

        // Crear instancia de TCPDF o tu clase personalizada para generar PDF
        $pdf = new Reportes('P');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);
        $pdf->Ln(6);

        // Realizar alguna operación con los IDs de bien seleccionados:
        $bienes = $entityManager->getRepository(Bien::class)->findBy(['idBien' => $ids]);

        $pdf->MultiCell(30, 7, "Codigo bien ", "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(30, 7, "Descripcion ", "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(30, 7, "Estado ", "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(30, 7, "Observacion ", "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(30, 7, "Usuario Alta ", "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(30, 7, "Responsable ", "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->Ln(); // salto de línea
        $pdf->SetFont('helvetica', '', 11);

        foreach ($bienes as $bien) {
            $movimiento = $entityManager->getRepository(Movimiento::class)->find($bien->getUltimoIdMovimiento());
            $responsable = $entityManager->getRepository(Responsable::class)->find($movimiento->getResponsableIdResponsablePlanta());

            $pdf->MultiCell(30, 7, $bien->getCodigo(), "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(30, 7, $bien->getDescripcionObservacion(), "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(30, 7, $bien->getEstado(), "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(30, 7, $bien->getObservacion(), "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(30, 7, $bien->getIdUser(), "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(30, 7, $responsable->getNombre(), "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->Ln(); // salto de línea
            // Verificar si se necesita agregar una nueva página
            if ($pdf->GetY() > 250) { // Ajusta el valor 250 según tus necesidades
                $pdf->AddPage();
                // Vuelve a imprimir las celdas de encabezado
                $pdf->MultiCell(30, 7, "Codigo bien ", "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(30, 7, "Descripcion ", "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(30, 7, "Estado ", "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(30, 7, "Observacion ", "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(30, 7, "Usuario Alta ", "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(30, 7, "Responsable ", "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->Ln(); // salto de línea
            }
        }

        $filename = "bienes";
        ob_end_clean();
        $pdf->Output("$filename.pdf", 'I');

        // genero una respuesta para la descarga del archivo
        $response = new BinaryFileResponse($filename);
        $response->setContentDisposition(
                ResponseHeaderBag::DISPOSITION_ATTACHMENT,
                $filename
        );
        $response->deleteFileAfterSend(true);

        return $response;
    }

    // ------------------------------------------------------------------
    #[Route('/pdfFiltro_tabla', name: 'app_pdf_filtro_tabla', methods: ['GET', 'POST'])]
    public function pdfFiltroTabla(Request $request, EntityManagerInterface $entityManager, ManagerRegistry $doctrine): Response {
        //arma el arreglo con los ids que tiene por parametro en el link
        $ids = explode(',', $request->query->get('ids'));
        $filtro = $request->query->get('filtro');
        $bienes = $entityManager->getRepository(Bien::class)->findBy(['idBien' => $ids]);

// Crear instancia de TCPDF o tu clase personalizada para generar PDF
        $pdf = new Reportes('L');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);
        $pdf->Ln(6);
        $pdf->SetFont('helvetica', 'B', 11);
        $pdf->MultiCell(180, 6, "BIENES INVENTARIADOS - Filtro aplicado: " . $filtro, 0, 'L', 0, 1, '', '', true);
        $pdf->Ln(2);
        // Realizar alguna operación con los IDs de bien seleccionados:
        //$bienes = $entityManager->getRepository(Bien::class)->findBy(['idBien' => $ids]);
        $pdf->SetFont('helvetica', '', 10);
        $pdf->MultiCell(30, 7, "Codigo bien ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(60, 7, "Descripcion ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(60, 7, "Descripcion Obs ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        //$pdf->MultiCell(40, 7, "Ubicacion ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(40, 7, "Estado ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(50, 7, "Observacion ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(40, 7, "Responsable ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        //$pdf->MultiCell(30, 7, "Usuario Alta ", "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->Ln(); // salto de línea
        $pdf->SetFont('helvetica', '', 10);

        foreach ($bienes as $bien) {
            $movimiento = $entityManager->getRepository(Movimiento::class)->find($bien->getUltimoIdMovimiento());
            $responsable = $entityManager->getRepository(Responsable::class)->find($movimiento->getResponsableIdResponsablePlanta());

            $pdf->MultiCell(30, 7, $bien->getCodigo(), "LRB", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(60, 7, $bien->getRamaIdRama()->getTipoIdTipo()->getNombreTipo() . "-" . $bien->getRamaIdRama(), "LTB", 'L', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(60, 7, $bien->getDescripcionObservacion(), "LTB", 'L', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            //$pdf->MultiCell(40, 7, $bien->getUbicacionIdUbicacion(), "LTB", 'L', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(40, 7, $bien->getEstado(), "LRB", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(50, 7, $bien->getObservacion(), "LRB", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(40, 7, $responsable->getNombre(), "LRB", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            //$pdf->MultiCell(30, 7, $bien->getIdUser(), "L", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->Ln(); // salto de línea
            // Verificar si se necesita agregar una nueva página
            if ($pdf->GetY() > 180) { // Ajusta el valor 250 según tus necesidades
                $pdf->AddPage();
                // Vuelve a imprimir las celdas de encabezado y el titulo
                $pdf->SetFont('helvetica', 'B', 11);
                $pdf->MultiCell(180, 6, "BIENES INVENTARIADOS - Filtro aplicado: " . $filtro, 0, 'L', 0, 1, '', '', true);
                $pdf->Ln(2);
                $pdf->MultiCell(30, 7, "Codigo bien ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(60, 7, "Descripcion ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(60, 7, "Descripcion Obs ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(40, 7, "Estado ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(50, 7, "Observacion ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(40, 7, "Responsable ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                //     $pdf->MultiCell(30, 7, "Usuario Alta ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->Ln(); // salto de línea
                $pdf->SetFont('helvetica', '', 10);
            }
        }

        $filename = "bienes";
        ob_end_clean();
        $pdf->Output("$filename.pdf", 'I');

        // genero una respuesta para la descarga del archivo
        $response = new BinaryFileResponse($filename);
        $response->setContentDisposition(
                ResponseHeaderBag::DISPOSITION_ATTACHMENT,
                $filename
        );
        $response->deleteFileAfterSend(true);

        return $response;
    }

//-------------------------------------------------------------------------------------

    #[Route('/returnCSV', name: 'app_csv_bienes', methods: ['GET', 'POST'])]
    public function returnCSV(Request $request, EntityManagerInterface $entityManager, ManagerRegistry $doctrine): Response {
        $ids = explode(',', $request->query->get('ids'));
        $filtro = $request->query->get('filtro');
        $bienes = $entityManager->getRepository(Bien::class)->findBy(['idBien' => $ids]);

        $csv = Writer::createFromString('');
        $csv->insertOne(['Codigo de bien', 'Descripcion', 'Descripcion Obs', 'Estado', 'Fecha de alta', 'Responsable']);

        foreach ($bienes as $bien) {
            if (empty($bien->getFechaBaja)) { //si no tiene fecha de baja, osea el bien esta de alta
                $movimiento = $entityManager->getRepository(Movimiento::class)->find($bien->getUltimoIdMovimiento());
                $responsable = $entityManager->getRepository(Responsable::class)->find($movimiento->getResponsableIdResponsablePlanta());
                $fecha = $bien->getFechaAlta()->format('d/m/Y');
                $csv->insertOne([$bien->getCodigo(), $bien->getRamaIdRama()->getTipoIdTipo()->getNombreTipo() . "-" . $bien->getRamaIdRama(), $bien->getDescripcionObservacion(), $bien->getEstado(), $fecha, $responsable->getNombre()]);
            }
        }

        $filename = 'bienes.csv';

        $response = new StreamedResponse(function () use ($csv) {
                    $outputStream = fopen('php://output', 'w');
                    fwrite($outputStream, $csv->getContent());
                    fclose($outputStream);
                });

        $response->headers->set('Content-Type', 'text/csv');
        $response->headers->set('Content-Disposition', $response->headers->makeDisposition(
                        ResponseHeaderBag::DISPOSITION_ATTACHMENT,
                        $filename
        ));

        return $response;
    }

    //------------------------------------------------------------------------------------------------------------------------------

    function multipleAsignacionNew($responsable, $bienes, $responsableEntrega, $responsableFunc, $oficinaNew) {
        $entityManager = $this->getDoctrine()->getManager();
        $ceseM = $entityManager->getRepository(TipoMovimiento::class)->find(13);
        $asignacionM = $entityManager->getRepository(TipoMovimiento::class)->find(2);
        $oficina = $entityManager->getRepository(Oficina::class)->find($responsable->getOficinaIdOficina());

        //defino para armar una lista y pasar como parametro cuando arma el pdf
        $listaASIGNACION = "";
        $listaCESE = "";

        //las entidades de ubicacion y la obtencion de su atributo id   
        $ubi = $entityManager->getRepository(Oficina::class)->find($responsable->getOficinaIdOficina());
        $ubicacionNueva = $ubi->getUbicacionIdUbicacion();
        $uNew = $ubicacionNueva->getIdUbicacion();

        $user = $this->getUser();

        foreach ($bienes as $bien) {

            $uvieja = $entityManager->getRepository(Movimiento::class)->find($bien->getUltimoIdMovimiento());
            $ubicacionVieja = $uvieja->getUbicacionIdUbicacion();
            $responsable_func_Cese = $entityManager->getRepository(Responsable::class)->find($uvieja->getResponsableIdResponsableFunc());
            $responsable_planta_Cese = $entityManager->getRepository(Responsable::class)->find($uvieja->getResponsableIdResponsablePlanta());

            //    if ($uvieja->getResponsableIdResponsablePlanta() != $responsable) { //si el responsable actual es diferente al que lo quiere cambiar
            $fechaActual = new \DateTime();

            //aca tengo que buscar el movimiento antes de ser guardado y comparar lo que cambia
            $mov = $bien->getUltimoIdMovimiento();
            $movimientoLast = $entityManager->getRepository(Movimiento::class)->find($mov);

            //primero hago el cese
            $movimiento = new Movimiento();
            $movimiento->setTipoMovimientoIdtipoMovimiento($ceseM);
            $movimiento->setFechaMovimiento($fechaActual);
            $movimiento->setBienIdBien($bien);
            $movimiento->setOficinaIdOficina($oficina->getIdOficina());
            $movimiento->setEstadoBien("ACTIVO");
            $movimiento->setFechaAlta($bien->getFechaAlta());
            $movimiento->setObservacion("Cese por nueva asignacion");
            $movimiento->setUsuarioAlta($user->getUsername());
            $movimiento->setUbicacionIdUbicacion($ubicacionVieja); //ya tengo el id de la ubicacion
//------25-9-2023
            $movimiento->setResponsableIdResponsableFunc($responsable_func_Cese);
            $movimiento->setResponsableIdResponsablePlanta($responsable_planta_Cese);
//---------------
            $entityManager->persist($movimiento);
            $entityManager->flush();
            $movimientoC = $movimiento;

            //el movimiento de asignacion
            $movimiento = new Movimiento();
            $movimiento->setTipoMovimientoIdtipoMovimiento($asignacionM);
            $movimiento->setFechaMovimiento($fechaActual);
            $movimiento->setBienIdBien($bien);
            $movimiento->setOficinaIdOficina($oficinaNew->getIdOficina());
            $movimiento->setEstadoBien("ACTIVO");
            $movimiento->setFechaAlta($bien->getFechaAlta());
            //if ($responsable->isFuncionario()) {
            $movimiento->setResponsableIdResponsableFunc($responsableFunc);
            //} else {
            $movimiento->setResponsableIdResponsablePlanta($responsable);
            //}
            //------25-9-2023               
            /*
              if ($responsableFunc->getIdResponsable()) {
              $movimiento->setResponsableIdResponsableFunc($responsableFunc);
              } */
//----------------                
            $movimiento->setObservacion("Asignacion multiple");
            $movimiento->setUsuarioAlta($user->getUsername());
            $movimiento->setUbicacionIdUbicacion($uNew);
            $entityManager->persist($movimiento);
            $entityManager->flush();

            //la asignacion en la entidad
            $asignacion = new Asignacion();
            $asignacion->setFechaAsignacion($fechaActual);
            $asignacion->setMovimientoIdMovimiento($movimiento);
            $asignacion->setApenomQuienEntrego($responsableEntrega);
            $asignacion->setObservacion("Asignacion Multiple");
            $entityManager->persist($asignacion);
            $entityManager->flush();

            $idMovimiento = $movimiento->getIdMovimiento();
            $tipo = $entityManager->getRepository(Tipo::class)->find(($bien->getRamaIdRama())->getTipoIdTipo());

            //actualizar ultimo idMovimiento en bien
            $bien->setUltimoIdMovimiento($movimiento);
            //}
            //agrego movimiento de cese y datos del cese 
            $cese = new CeseMovimiento();
            $cese->setFechaCese($fechaActual);
            $cese->setObservacion("CESE MOVIMIENTO");
            $cese->setMovimientoIdMovimiento($movimientoC); // movimiento del cese del bien
            $cese->setMovimientoIdMovimientoCese($movimientoLast); //movimiento que cesa (el anterior)
            $cese->setMovimientoIdMovimientoNew($movimiento); //movimiento de la nueva asignacion
            $entityManager->persist($cese);
            $entityManager->flush();

            //listas para pasar al pdf 
            $listaASIGNACION .= $movimiento->getIdMovimiento() . ",";
            $listaCESE .= $movimientoLast->getIdMovimiento() . ",";
        } //fin del for


        $idMovimientoLast = $movimientoLast->getIdMovimiento();
        $idMovimiento = $movimiento->getIdMovimiento();

        //  die();

        return $this->redirectToRoute('app_multipleAsignacionPdf', array('listaASIGNACION' => $listaASIGNACION, 'listaCESE' => $listaCESE, 'responsableEntrega' => $responsableEntrega));

        //$this->multipleAsignacion_pdf($responsable, $bienes, $responsableEntrega, $responsableFunc, $oficinaNew);
    }

    //------------------------------------------------------------------------------------------------------------------------------

    #[Route('/multipleAsignacionPdf/{listaASIGNACION}/{listaCESE}/{responsableEntrega}', name: 'app_multipleAsignacionPdf', methods: ['GET'])]
    //   function multipleAsignacion_pdf($responsable, $bienes, $responsableEntrega, $responsableFunc, $oficinaNew): Response  {
            function multipleAsignacionPdf($listaASIGNACION, $listaCESE, $responsableEntrega, EntityManagerInterface $entityManager): Response {
        $entityManager = $this->getDoctrine()->getManager();

        $arr_ids_asignacion = explode(',', $listaASIGNACION);
        $arr_ids_cese = explode(',', $listaCESE);

        /* echo "<pre>";
          print_r($arr_ids_asignacion);
          echo "</pre>";
          die(); */
        $movimiento = $entityManager->getRepository(Movimiento::class)->find($arr_ids_asignacion[0]);
        $movimientoLast = $entityManager->getRepository(Movimiento::class)->find($arr_ids_cese[0]);

        $responsableP = $entityManager->getRepository(Responsable::class)->find($movimiento->getresponsableIdResponsablePlanta());
        $responsableF = $entityManager->getRepository(Responsable::class)->find($movimiento->getresponsableIdResponsableFunc());

        //las entidades de ubicacion y la obtencion de su atributo id   
        $ubi = $entityManager->getRepository(Oficina::class)->find($responsableP->getOficinaIdOficina());
        $ubicacionNueva = $ubi->getUbicacionIdUbicacion();
        $uNew = $ubicacionNueva->getIdUbicacion();

        $pdf = new Reportes('P');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);
        $pdf->Ln(6);

        $pdf->SetFont('helvetica', 'B', 12);
        $pdf->MultiCell(180, 6, "BI-02 [ASIGNACION] ", 0, 'R', 0, 1, '', '', true);
        $pdf->Ln(4);

        //$pdf->MultiCell(90, 15, " " . " ", 1, '', 0, 0, '', '', true, 0, false, true, 15, 'M', true);
        $pdf->MultiCell(180, 10, "FECHA: " . date("d/m/Y"), 1, 'R', 0, 1, '', '', true, 0, false, true, 10, 'M', true);
        $pdf->Ln(7);

        $pdf->MultiCell(180, 6, "ASIGNACIONES BIENES DE CAPITAL", 'LRBT', 'C', 0, 1, '', '', true);
        $pdf->MultiCell(180, 6, "Responsable de la tenencia, guarda y conservación: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->SetFont('helvetica', '', 11);
        $pdf->MultiCell(40, 6, "Oficina: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(140, 6, $responsableP->getOficinaIdOficina(), "R", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(40, 7, "Ubicación: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $ubicacionNueva->getCalle() . " " . $ubicacionNueva->getNro(), "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Agente: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $responsableP->getNombre(), "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->MultiCell(40, 7, "Responsable Superior: ", "L", 'R', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(140, 7, $responsableF->getNombre(), "R", 'L', 0, 1, '', '', true, 0, false, true, 7, 'B', true);

        $pdf->SetFont('helvetica', 'B', 11);
        $pdf->MultiCell(180, 6, "Datos de los bienes asignados: ", "RL", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->Ln(1);
        $pdf->SetFont('helvetica', '', 10);
        $pdf->MultiCell(20, 7, "Comprobante ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(20, 7, "Codigo bien ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(80, 7, "Descripcion ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(30, 7, "Nro Sari ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(30, 7, "Nro Serie ", "LTBR", 'C', 0, 1, '', '', true, 0, false, true, 6, 'B', true);
        //$pdf->MultiCell(40, 7, "Ubicacion ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        for ($i = 0; $i < count($arr_ids_asignacion) - 1; $i++) {

            $movimientoAux = $entityManager->getRepository(Movimiento::class)->find($arr_ids_asignacion[$i]);
            $tipo = $entityManager->getRepository(Tipo::class)->find(($movimientoAux->getBienIdBien()->getRamaIdRama())->getTipoIdTipo());

            $pdf->MultiCell(20, 7, $movimientoAux->getIdMovimiento(), "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(20, 7, $tipo->getIdTipo() . "-" . $movimientoAux->getBienIdBien()->getRamaIdRama()->getIdRama() . "-" . $movimientoAux->getBienIdBien()->getIdBien(), "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            $pdf->MultiCell(80, 7, $tipo->getNombreTipo() . "-" . $movimientoAux->getBienIdBien()->getRamaIdRama()->getRama(), "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            if ($movimientoAux->getBienIdBien()->getNroSari()) {
                $pdf->MultiCell(30, 7, $movimientoAux->getBienIdBien()->getNroSari(), "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            } else {
                $pdf->MultiCell(30, 7, "", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            }
            if ($movimientoAux->getBienIdBien()->getNroSerie()) {
                $pdf->MultiCell(30, 7, $movimientoAux->getBienIdBien()->getNroSerie(), "LTBR", 'C', 0, 1, '', '', true, 0, false, true, 6, 'B', true);
            } else {
                $pdf->MultiCell(30, 7, "", "LTBR", 'C', 0, 1, '', '', true, 0, false, true, 6, 'B', true);
            }
        }$posi = $pdf->GetY();
//firma y final del pdf
        if ($pdf->GetY() > 250) { // Ajusta el valor 250 según tus necesidades
            $pdf->AddPage();
        } else {
            $pdf->MultiCell(180, 230 - $pdf->GetY(), "", "LTBR", 'C', 0, 1, '', '', true, 0, false, true, 6, 'B', true);
        }
        //  $pdf->MultiCell(180, 7, "", "LRB", 'L', 0, 1, '', '', true, 0, false, true, 20, 'B', true);
        $pdf->Ln(3);
        $pdf->MultiCell(90, 7, "", "LT", 'L', 0, 0, '', '', true, 0, false, true, 10, 'B', true);
        $pdf->MultiCell(90, 7, "Receptor", "LRTB", 'L', 0, 1, '', '', true, 0, false, true, 10, 'B', true);

        $pdf->MultiCell(90, 7, "", "LR", 'L', 0, 0, '', '', true, 0, false, true, 15, 'B', true);
        $pdf->MultiCell(90, 7, "Nombre y Apellido:.................................................", "R", 'L', 0, 1, '', '', true, 0, false, true, 15, 'B', true);

        $pdf->MultiCell(90, 7, "Firma y Aclaracion - " . $responsableEntrega, "LRB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);
        $pdf->MultiCell(90, 7, "Firma y Aclaracion Receptor", "RB", 'C', 0, 0, '', '', true, 0, false, true, 30, 'B', true);

        $nombreArchivo = 'bienes_asignados.pdf';
        // Generar el contenido del PDF
        //$content = $pdf->Output('', 'S');
        $cache_dir = $this->getParameter('kernel.cache_dir');
        $filename = $pdf->Output($cache_dir . '/' . $nombreArchivo, 'F');

        ob_end_clean();
        $pdf->Output("$filename.pdf", 'I');

        //application/pdf
        $response = new BinaryFileResponse($filename);
        $response->headers->set('Content-type', 'application/octet-stream');
        $response->deleteFileAfterSend(true);
        $response->setContentDisposition(
                ResponseHeaderBag::DISPOSITION_ATTACHMENT,
                $nombreArchivo
        );

        return $response;
    }

//---------------------------------------------------------------------------------
    #[Route('/controlInventario', name: 'app_controlInventario')]
    public function controlInventario(Request $request, EntityManagerInterface $entityManager): Response {

        $session = $request->getSession();
        // $fechaAlta = new \DateTime ();
        $userId = $this->getUser()->getId();
        $user = $entityManager->getRepository(User::class)->find($userId);
        $bienesIds = $request->request->get('selected_biens');
        $fechaControl = new \DateTime($request->request->get('fechaControl'));

        // Renderizar la página inicial si no se han seleccionado bienes
        $biens = $entityManager->getRepository(Bien::class)->findAll();
        $ubicaciones = $entityManager->getRepository(Ubicacion::class)->findAll();

        if ($bienesIds) {
            // Buscar los bienes seleccionados en la base de datos
            $bienes = $entityManager->getRepository(Bien::class)->findBy(['idBien' => $bienesIds]);

            foreach ($bienes as $bien) {

                //agregar registro en controlInventarioH
                $control = new ControlInventarioH();
                $control->setBienIdBien($bien);
                $control->setFechaControl($fechaControl);
                $control->setFechaAlta(new \DateTime());
                $control->setIdUser($user);
                //actualizar en bien el ultimo_id_control
                $entityManager->persist($control);
                $entityManager->flush();
                $idControl = $control->getIdControl();

                $bien->setUltimoIdControl($control);
                $entityManager->persist($bien);
                $entityManager->flush();
            }

            $mensaje_txt = "Se actualizaron correctamente los datos de control de inventario";
            $session->getFlashBag()->add('aviso', $mensaje_txt);

            return $this->redirectToRoute('app_controlInventario', [], Response::HTTP_SEE_OTHER);
        }

        return $this->render('bien/controlInventario.html.twig', [
                    'biens' => $biens,
                    'ubicaciones' => $ubicaciones,
        ]);
    }

    //------------------------------------------------------------------------------------------------------------------------------
    #[Route('/pdf_controlInventario', name: 'app_pdf_controlInventario', methods: ['GET'])]
            function pdf_controlInventario() {

        $entityManager = $this->getDoctrine()->getManager();

        $bienes = $entityManager
                ->getRepository(Bien::class)
                ->findBy(array('fechaBaja' => null), array('ultimoIdControl' => 'ASC'));
        $ubicaciones=$entityManager->getRepository(Ubicacion::class)->findBy(array());
        
       /*  foreach ($ubicaciones as $ubicacion){
             //   if ($ubicacion->getIdUbicacion()==$bien->getUltimoMovimiento()->getUbicacionIdUbicacion()){
                  //  $pdf->MultiCell(50, 7, "Ubicacion ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                  echo $ubicacion->getIdUbicacion();
               // } else {
            //        $pdf->MultiCell(50, 7, "Sin dato ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                //}
            }
            die();*/
        /*    $i = 0;
          foreach ($bienes as $bien) {
          if ($bien->getUltimoIdControl()) {
          // $arr_bien[$i]['fechaControl']=$bien->getUltimoIdControl()->getFechaControl()->format('d/m/Y');
          $arr_bien[$i]['idBien'] = $bien->getIdBien();
          $arr_bien[$i]['fechaControl']=$bien->getUltimoIdControl()->getFechaControl()->format('d/m/Y');
          $i++;
          }
          } */
        /* echo "<pre>";
          print_r($arr_bien);
          echo "</pre>";

          echo count($bienes);
          die();
         */
        $pdf = new Reportes('L');
        $pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);
        $pdf->Ln(6);

        $pdf->SetFont('helvetica', 'B', 11);
        $pdf->MultiCell(180, 6, "BIENES VERIFICADOS", 0, 'L', 0, 1, '', '', true);
        $pdf->Ln(4);

        $pdf->SetFont('helvetica', '', 9);
        $pdf->MultiCell(20, 7, "Codigo bien ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(60, 7, "Descripcion ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(60, 7, "Descripcion Obs ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(60, 7, "Responsable ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(50, 7, "Ubicacion ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
        $pdf->MultiCell(30, 7, "Fecha Relevamiento ", "LTBR", 'C', 0, 1, '', '', true, 0, false, true, 6, 'B', true);
        foreach ($bienes as $bien) {
            if ($bien->getUltimoIdControl()) {
                $pdf->MultiCell(20, 7, $bien->getCodigo(), "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(60, 7,  $bien->getRamaIdRama()->getTipoIdTipo()->getNombreTipo() ."-".$bien->getRamaIdRama(), "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(60, 7, $bien->getDescripcionObservacion(), "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                $pdf->MultiCell(60, 7,$bien->getUltimoIdMovimiento()->getResponsableIdResponsablePlanta(), "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
            foreach ($ubicaciones as $ubicacion){
                if ($ubicacion->getIdUbicacion()==$bien->getUltimoIdMovimiento()->getUbicacionIdUbicacion()){
                    $pdf->MultiCell(50, 7, $ubicacion->getCalle()." ".$ubicacion->getNro(), "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                } /*else {
                    $pdf->MultiCell(50, 7, "Sin dato ", "LTBR", 'C', 0, 0, '', '', true, 0, false, true, 6, 'B', true);
                }*/
            }
                
                $pdf->MultiCell(30, 7,$bien->getUltimoIdControl()->getFechaControl()->format('d/m/Y'), "LTBR", 'C', 0, 1, '', '', true, 0, false, true, 6, 'B', true);
            }
        }
        $nombreArchivo = 'inventario.pdf';
        // Generar el contenido del PDF
        //$content = $pdf->Output('', 'S');
        $cache_dir = $this->getParameter('kernel.cache_dir');
        $filename = $pdf->Output($cache_dir . '/' . $nombreArchivo, 'F');

        ob_end_clean();
        $pdf->Output("$filename.pdf", 'I');

        //application/pdf
        /*     $response = new BinaryFileResponse($filename);
          $response->headers->set('Content-type', 'application/octet-stream');
          $response->deleteFileAfterSend(true);
          $response->setContentDisposition(
          ResponseHeaderBag::DISPOSITION_ATTACHMENT,
          $nombreArchivo
          );

          return $response; */
    }
}
