<?php

namespace App\Controller;

use App\Entity\CabeceraFactura;
use App\Entity\DetalleFactura;
use App\Form\DetalleFacturaType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

#[Route('/detalle/factura')]
class DetalleFacturaController extends AbstractController {

    #[Route('/', name: 'app_detalle_factura_index', methods: ['GET'])]
    public function index(EntityManagerInterface $entityManager): Response {
        $detalleFacturas = $entityManager
                ->getRepository(DetalleFactura::class)
                ->findAll();

        return $this->render('detalle_factura/index.html.twig', [
                    'detalle_facturas' => $detalleFacturas,
        ]);
    }

    #[Route('/new', name: 'app_detalle_factura_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response {

        $id = $request->get('idFactura'); //aca esta lo que me da el controller de la factura (gracias GUS!)

        $f = $entityManager->getRepository(CabeceraFactura::class)->find($id);
        $fechaFactura = $f->getFechaFactura()->format("d-m-Y");
        $nroF = $f->getNroFactura();
        $totalFactura = $f->getImporteTotal();
        $detalleFactura = new DetalleFactura();
        $form = $this->createForm(DetalleFacturaType::class, $detalleFactura);
        $form->handleRequest($request);

        $total = 0;
        $all_renglones = $entityManager->getRepository(DetalleFactura::class)->findBy(array('cabeceraFacturaIdCabeceraFactura' => $id));
        foreach ($all_renglones as $renglon) {
            $subtotal = $renglon->getCantidad() * $renglon->getImporteUnitario();
            $total += $subtotal;
        }
        if ($form->isSubmitted() && $form->isValid()) {
            $objCabecera = $entityManager->getRepository(CabeceraFactura::class)->find($id);
            $detalleFactura->setCabeceraFacturaIdCabeceraFactura($objCabecera);
            $entityManager->persist($detalleFactura);
            $entityManager->flush();

            //return $this->redirectToRoute('app_factura_index', [], Response::HTTP_SEE_OTHER);
            return $this->redirectToRoute('app_detalle_factura_new', ['idFactura' => $id], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('detalle_factura/new.html.twig', [
                    'detalle_factura' => $detalleFactura,
                    'idFactura' => $id,
                    'nroFactura' => $nroF,
                    'fechaFactura' => $fechaFactura,
                    'totalFactura' => $totalFactura,
                    'all_renglones' => $all_renglones,
                    'total' => $total,
                    'form' => $form,
        ]);
    }
//------------------------------------------------------------------------------------
    #[Route('/{idDetalleFactura}', name: 'app_detalle_factura_show', methods: ['GET'])]
    public function show(DetalleFactura $detalleFactura): Response {
        return $this->render('detalle_factura/show.html.twig', [
                    'detalle_factura' => $detalleFactura,
        ]);
    }
//-------------------------------------------------------------------------------------------
    #[Route('{idDetalleFactura}/edit', name: 'app_detalle_factura_edit', methods: ['GET', 'POST'])]
    public function edit(Request $request,  DetalleFactura $detalleFactura, EntityManagerInterface $entityManager): Response {
        $form = $this->createForm(DetalleFacturaType::class, $detalleFactura);
        $form->handleRequest($request);
      
        $idFactura=$detalleFactura->getCabeceraFacturaIdCabeceraFactura()->getIdCabeceraFactura();
       /* $f = $entityManager->getRepository(CabeceraFactura::class)->find($idFactura);
        $fechaFactura = $f->getFechaFactura()->format("d-m-Y");
        $nroF = $f->getNroFactura();
        $totalFactura = $f->getImporteTotal();
        $total = 0;
        $all_renglones = $entityManager->getRepository(DetalleFactura::class)->findBy(array('cabeceraFacturaIdCabeceraFactura' => $id));
        foreach ($all_renglones as $renglon) {
            $subtotal = $renglon->getCantidad() * $renglon->getImporteUnitario();
            $total += $subtotal;
        }
*/
        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->flush();

            //return $this->redirectToRoute('app_detalle_factura_index', [], Response::HTTP_SEE_OTHER);
            return $this->redirectToRoute('app_factura_edit', ['idCabeceraFactura'=>$idFactura], Response::HTTP_SEE_OTHER);
            
        }

          return $this->renderForm('detalle_factura/edit.html.twig', [
          'detalle_factura' => $detalleFactura,
          'idFactura'=>$idFactura,    
          'form' => $form,
          ]);
         
      /*  return $this->renderForm('detalle_factura/edit.html.twig', [
                    'detalle_factura' => $detalleFactura,
                    'idFactura' => $id,
                    'nroFactura' => $nroF,
                    'fechaFactura' => $fechaFactura,
                    'totalFactura' => $totalFactura,
                    'all_renglones' => $all_renglones,
                    'total' => $total,
                    'form' => $form,
        ]);*/
    }

//-----------------------------------------------------------------------------
    #[Route('/{idDetalleFactura}', name: 'app_detalle_factura_delete', methods: ['POST'])]
    public function delete(Request $request, DetalleFactura $detalleFactura, EntityManagerInterface $entityManager): Response {
        if ($this->isCsrfTokenValid('delete' . $detalleFactura->getIdDetalleFactura(), $request->request->get('_token'))) {
            $idCabeceraFactura = $detalleFactura->getCabeceraFacturaIdCabeceraFactura();
            $entityManager->remove($detalleFactura);
            $entityManager->flush();
        }

        //   return $this->redirectToRoute('app_detalle_factura_index', [], Response::HTTP_SEE_OTHER);
        return $this->redirectToRoute('app_factura_edit', ['idCabeceraFactura' => $idCabeceraFactura], Response::HTTP_SEE_OTHER);
        //path('app_detalle_factura_edit', {'idCabeceraFactura': cabecera_factura.idCabeceraFactura})
    }

    //--------------------------------------------------------------------------

    #[Route('/eliminarRenglon/{idDetalleFactura}', name: 'app_renglon_eliminar', methods: ['GET', 'POST'])]
    public function eliminarRenglon(Request $request, DetalleFactura $detalleFactura, EntityManagerInterface $entityManager): Response {

        //$id = $request->get('idFactura');
        // $programa->setFechaBaja(new \datetime());
        $idFactura = $detalleFactura->getCabeceraFacturaIdCabeceraFactura()->getIdCabeceraFactura();
        $entityManager->remove($detalleFactura);
        $entityManager->flush();

        return $this->redirectToRoute('app_factura_edit', ['idCabeceraFactura'=>$idFactura], Response::HTTP_SEE_OTHER);
        
        //return $this->redirectToRoute('app_factura_', [], Response::HTTP_SEE_OTHER);        
    }

//-------------------------------------------------------------------------- 
}
