<?php

namespace App\Controller;

use App\Entity\CabeceraFactura;
use App\Entity\DetalleFactura;
use App\Form\CabeceraFacturaType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;
use App\Entity\User;
use App\Entity\UserBase;
use DateTime;

#[Route('/factura')]
class FacturaController extends AbstractController
{
    #[Route('/', name: 'app_factura_index', methods: ['GET'])]
    public function index(EntityManagerInterface $entityManager): Response
    {
        $cabeceraFacturas = $entityManager
            ->getRepository(CabeceraFactura::class)
            ->findAll();

        return $this->render('factura/index.html.twig', [
            'cabecera_facturas' => $cabeceraFacturas,
        ]);
    }

    #[Route('/new', name: 'app_factura_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response
    {
        $cabeceraFactura = new CabeceraFactura();
        $form = $this->createForm(CabeceraFacturaType::class, $cabeceraFactura);
        $form->handleRequest($request);

        
        if ($form->isSubmitted() && $form->isValid()) {
             
            $user=$this->getUser(); //obtengo el usuario de la sesion
        
            $cabeceraFactura->setUsuarioAlta($user->getUsername()); // pongo el usuario que esta cargando con el nombre de usuario
            $fechaActual = new \DateTime(); //saca la fecha del sistema para la fecha de alta 
            $cabeceraFactura->setFechaAlta($fechaActual); 
            $entityManager->persist($cabeceraFactura);
            $entityManager->flush();
            $id=$cabeceraFactura->getIdCabeceraFactura();  
            $fechaFactura=$cabeceraFactura->getFechaFactura()->format("d-m-Y");
    
            return $this->redirectToRoute('app_detalle_factura_new', array('idFactura' => $id,'fechaFactura'=>$fechaFactura), Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('factura/new.html.twig', [
            'cabecera_factura' => $cabeceraFactura,
            
            'form' => $form,
        ]);
    }

    #[Route('/{idCabeceraFactura}', name: 'app_factura_show', methods: ['GET'])]
    public function show(CabeceraFactura $cabeceraFactura,EntityManagerInterface $entityManager,$idCabeceraFactura): Response
    {
        $idCabecera= $idCabeceraFactura;
        //cabeceraFacturaIdCabeceraFactura
        $detalleFactura = $entityManager
        ->getRepository(DetalleFactura::class)
        ->findBy(['cabeceraFacturaIdCabeceraFactura' => $idCabecera]);

        return $this->render('factura/show.html.twig', [
            'cabecera_factura' => $cabeceraFactura,
            'detalles_factura' => $detalleFactura
        ]);
    }
//-------------------------------------------------------------------------------
    #[Route('/{idCabeceraFactura}/edit', name: 'app_factura_edit', methods: ['GET', 'POST'])]
    
    public function edit(Request $request, CabeceraFactura $cabeceraFactura, EntityManagerInterface $entityManager): Response
    {
        $form = $this->createForm(CabeceraFacturaType::class, $cabeceraFactura);
        $form->handleRequest($request);

        $idFactura=$cabeceraFactura->getIdCabeceraFactura();
       // $f = $entityManager->getRepository(CabeceraFactura::class)->find($idFactura);
       // $fechaFactura = $f->getFechaFactura()->format("d-m-Y");
      //  $nroF = $f->getNroFactura();
       // $totalFactura = $f->getImporteTotal();
        $total = 0;
        $all_renglones = $entityManager->getRepository(DetalleFactura::class)->findBy(array('cabeceraFacturaIdCabeceraFactura' => $idFactura));
        foreach ($all_renglones as $renglon) {
            $subtotal = $renglon->getCantidad() * $renglon->getImporteUnitario();
            $total += $subtotal;
        }
        
        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->flush();

            return $this->redirectToRoute('app_factura_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('factura/edit.html.twig', [
            'cabecera_factura' => $cabeceraFactura,
            'all_renglones'=>$all_renglones,
            'total'=>$total,
            'form' => $form,
        ]);
    }
    
//-------------------------------------------------------------------------------
    
    #[Route('/{idCabeceraFactura}', name: 'app_factura_delete', methods: ['POST'])]
    public function delete(Request $request, CabeceraFactura $cabeceraFactura, EntityManagerInterface $entityManager): Response
    {
        if ($this->isCsrfTokenValid('delete'.$cabeceraFactura->getIdCabeceraFactura(), $request->request->get('_token'))) {
            $entityManager->remove($cabeceraFactura);
            $entityManager->flush();
        }

        return $this->redirectToRoute('app_factura_index', [], Response::HTTP_SEE_OTHER);
    }
}
