<?php

namespace App\Controller;

use App\Entity\IngresoStock;
use App\Entity\Rama;
use App\Entity\Stock;
use App\Form\IngresoStockType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

#[Route('/ingreso/stock')]
class IngresoStockController extends AbstractController
{
    #[Route('/', name: 'app_ingreso_stock_index', methods: ['GET'])]
    public function index(EntityManagerInterface $entityManager): Response
    {
        $ingresoStocks = $entityManager
            ->getRepository(IngresoStock::class)
            ->findAll();

        return $this->render('ingreso_stock/index.html.twig', [
            'ingreso_stocks' => $ingresoStocks,
        ]);
    }
    public function agregarStock($rama,$cantidad,EntityManagerInterface $entityManager){
        $stock = $entityManager->getRepository(Stock::class)->findBy(['ramaIdRama' => $rama]);//obtener el objeto de stock 
        $stock->setStockAdministrativo($stock->getStockAdministrativo()+$cantidad);

    }
   
   

#[Route('/{idRam}/nuevo', name: 'app_ingreso_stock_nuevo', methods: ['GET', 'POST'])]
public function nuevo(Request $request, EntityManagerInterface $entityManager, $idRam): Response
{
    $ingresoStock = new IngresoStock();
    $form = $this->createForm(IngresoStockType::class, $ingresoStock);
    $form->handleRequest($request);

    $rama = ($entityManager->getRepository(Rama::class)->findOneBy(['rama'=>$idRam]))->getIdRama();
    
    if ($form->isSubmitted() && $form->isValid()) {
        $user = $this->getUser();
        $userEntity = $entityManager->getRepository(\App\Entity\User::class)->find($user->getId());
        $ingresoStock->setUsuarioAlta($userEntity);

        $entityManager->persist($ingresoStock);
        $entityManager->flush();

        $stock = $entityManager->getRepository(Stock::class)->findOneBy(['ramaIdRama' => $idRam]);
    }
    
    return $this->renderForm('ingreso_stock/nuevo.html.twig', [
        'ingreso_stock' => $ingresoStock,
        'idRama' => $rama,
        'form' => $form,
    ]);

}

    #[Route('/new', name: 'app_ingreso_stock_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response
    {
        $ingresoStock = new IngresoStock();
        $form = $this->createForm(IngresoStockType::class, $ingresoStock);
        $form->handleRequest($request);
        if ($form->isSubmitted() && $form->isValid()) {
             // Asigna el usuario de alta
            $user = $this->getUser();
            $userEntity = $entityManager->getRepository(\App\Entity\User::class)->find($user->getId());
            $ingresoStock->setUsuarioAlta($userEntity);

            $entityManager->persist($ingresoStock);
            $entityManager->flush();

            $rama=$ingresoStock->getRamaIdRama();
            $cantidad=$ingresoStock->getCantidadIngreso();

            $stock = $entityManager->getRepository(Stock::class)->findOneBy(['ramaIdRama' => $rama]);

            if($stock){ //si existe que actualice nomas
                //y que despues vaya a la pantalla del index del stock
                $stock->setStockAdministrativo($stock->getStockAdministrativo() + $cantidad);
                $stock->setStockFisico($stock->getStockFisico() + $cantidad);
                $stock->setFechaActualizacion(new \DateTime());
                $stock->setStockIdStock($stock);
                $entityManager->flush();
                $stocks = $entityManager
                ->getRepository(Stock::class)
                ->findAll();

            return $this->render('stock/index.html.twig', [
                'stocks' => $stocks,
            ]);
                    
            }
            else{
                return $this->redirectToRoute('app_stock_new', array('idRama' => $rama,'cantidad'=>$cantidad), Response::HTTP_SEE_OTHER);
            }
        }

        return $this->renderForm('ingreso_stock/new.html.twig', [
            'ingreso_stock' => $ingresoStock,
            'form' => $form,
        ]);
    }


    #[Route('/{idIngresoStock}', name: 'app_ingreso_stock_show', methods: ['GET'])]
    public function show(IngresoStock $ingresoStock): Response
    {
        return $this->render('ingreso_stock/show.html.twig', [
            'ingreso_stock' => $ingresoStock,
        ]);
    }

    #[Route('/{idIngresoStock}/edit', name: 'app_ingreso_stock_edit', methods: ['GET', 'POST'])]
    public function edit(Request $request, IngresoStock $ingresoStock, EntityManagerInterface $entityManager): Response
    {
        $form = $this->createForm(IngresoStockType::class, $ingresoStock);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->flush();

            return $this->redirectToRoute('app_ingreso_stock_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('ingreso_stock/edit.html.twig', [
            'ingreso_stock' => $ingresoStock,
            'form' => $form,
        ]);
    }

    #[Route('/{idIngresoStock}', name: 'app_ingreso_stock_delete', methods: ['POST'])]
    public function delete(Request $request, IngresoStock $ingresoStock, EntityManagerInterface $entityManager): Response
    {
        if ($this->isCsrfTokenValid('delete'.$ingresoStock->getIdIngresoStock(), $request->request->get('_token'))) {
            $entityManager->remove($ingresoStock);
            $entityManager->flush();
        }

        return $this->redirectToRoute('app_ingreso_stock_index', [], Response::HTTP_SEE_OTHER);
    }
}
