<?php

namespace App\Controller;

use App\Entity\Bien;
use App\Entity\Rama;
use App\Entity\Tipo;
use App\Form\BienType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;
use App\Entity\CabeceraFactura;
use App\Entity\Proveedor;
use App\Entity\TipoAdquisicion;
use Symfony\Component\HttpFoundation\JsonResponse;

use Doctrine\Persistence\ManagerRegistry;
#[Route('/bien')]
class BienController extends AbstractController {


    
    /**
     * Devuelve una cadena JSON con las ramas de los tipos con la identificación proporcionada.
     * 
     * @param Request $request
     * @return JsonResponse
     */
    #[Route('/bien_list_facturas', name: 'bien_list_facturas', methods: ['GET','POST'])]
    public function listFacturasOfProveedorAction(Request $request)
    {
        // Obtener administrador de entidades y repositorio
        $em = $this->getDoctrine()->getManager();
        $facturasRepository = $em->getRepository(CabeceraFactura::class);
        $facturasProveedor = $em->getRepository(Proveedor::class); //tengo todos los objetos proveedor
        
     
       
        $provedorEs = $request->request->all();
      //  $idProveedor=$provedorEs["bien"]["proveedorIdProveedor"];
        $provedorEs = $facturasProveedor->find($request->get("proveedorIdProveedor"));


        if($provedorEs->getOrganismoPublico()){
            $responseArray[] = array(
                "esOrganismoPublico" => $provedorEs->getOrganismoPublico(), 
            );
        }
        else{
        // Busque las facturas que pertenecen al proveedor con el ID dado como parámetro GET "proveedorid"
        $facturas = $facturasRepository->createQueryBuilder("q")
            ->where("q.proveedorIdProveedor = :idproveedor")
            ->setParameter("idproveedor", $request->query->get("proveedorIdProveedor"))
            ->getQuery()
            ->getResult();
        
        // Serializar en una matriz los datos que necesitamos, en este caso solo el nombre y la identificación
        // Nota: también puede usar un serializador, para fines explicativos, lo haremos manualmente
        $responseArray = array();
        foreach($facturas as $factura){
           $proveedor=$facturasProveedor->find($factura->getProveedorIdProveedor()); //buscos dentro de los objetos proveedor el que me coincide con el proveedor que tiene la factura

            $responseArray[] = array(
                "esOrganismoPublico" => $proveedor->isOrganismoPublico(), 
                "id" => $factura->getId(),
                "name" => $factura->getNumeroFactura(),
                
                
            );
        }
    }
        // Matriz de retorno con estructura de las facturas de la identificación de proveedor proporcionada
        return new JsonResponse($responseArray);

       
    }


    #[Route('/', name: 'app_bien_index', methods: ['GET'])]
    public function index(EntityManagerInterface $entityManager): Response {
        $biens = $entityManager
                ->getRepository(Bien::class)
                ->findAll();

        return $this->render('bien/index.html.twig', [
                    'biens' => $biens,
        ]);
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
    #[Route('/ramas/tipo/{idTipo}', name: 'app_ramas_de_tipo', methods: ['GET'], requirements:['idTipo'=>'\d+'])]
    public function ramasTipo(Request $request,$idTipo,EntityManagerInterface $entityManager,ManagerRegistry $doctrine): Response 
    {
     $ramas= $entityManager->getRepository(Rama::class)->findBy(['tipoIdTipo' => $idTipo ]);    
        
       return $this->json($ramas);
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
    #[Route('/tipoAdq/{idTipoAdquisicion}', name: 'app_tipoAdq', methods: ['GET'], requirements:['idTipoAdquisicion'=>'\d+'])]
    public function tipoAquisicion(Request $request,$idTipoAdquisicion,EntityManagerInterface $entityManager,ManagerRegistry $doctrine): Response 
    {
     $tipo= $entityManager->getRepository(TipoAdquisicion::class)->find($idTipoAdquisicion);    
       return $this->json($tipo);
    }

    

    #[Route('/new', name: 'app_bien_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response {

        $bien = new Bien();
        $form = $this->createForm(BienType::class, $bien);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->persist($bien);
            $entityManager->flush();

            return $this->redirectToRoute('app_bien_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('bien/new.html.twig', [
                    'bien' => $bien,
                    'form' => $form,
        ]);
    }

    #[Route('/{idBien}/show', name: 'app_bien_show', methods: ['GET'])]
    public function show(Bien $bien): Response {
        return $this->render('bien/show.html.twig', [
                    'bien' => $bien,
        ]);
    }

    #[Route('/{idBien}/edit', name: 'app_bien_edit', methods: ['GET', 'POST'])]
    public function edit(Request $request, Bien $bien, EntityManagerInterface $entityManager): Response {
        $form = $this->createForm(BienType::class, $bien);
        $form->handleRequest($request);

        $data = $request->request->get('form');
        var_dump($data);
        die();
        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->flush();

            return $this->redirectToRoute('app_bien_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('bien/edit.html.twig', [
                    'bien' => $bien,
                    'form' => $form,
        ]);
    }

    #[Route('/{idBien}/delete', name: 'app_bien_delete', methods: ['POST'])]
    public function delete(Request $request, Bien $bien, EntityManagerInterface $entityManager): Response {
        if ($this->isCsrfTokenValid('delete' . $bien->getIdBien(), $request->request->get('_token'))) {
            $entityManager->remove($bien);
            $entityManager->flush();
        }

        return $this->redirectToRoute('app_bien_index', [], Response::HTTP_SEE_OTHER);
    }

}
