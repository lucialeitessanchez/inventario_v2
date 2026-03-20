<?php

namespace App\Controller;

use App\Entity\EgresoStock;
use App\Entity\IngresoStock;
use App\Entity\Rama;
use App\Entity\Stock;
use App\Form\StockType;
use App\Entity\User;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;


#[Route('/stock')]
class StockController extends AbstractController
{
    #[Route('/', name: 'app_stock_index', methods: ['GET'])]
    public function index(EntityManagerInterface $entityManager): Response
    {
        $stocks = $entityManager
            ->getRepository(Stock::class)
            ->findAll();

        return $this->render('stock/index.html.twig', [
            'stocks' => $stocks,
        ]);
    }

    #[Route('/new', name: 'app_stock_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response
    {
        
        $rama= $request->get('idRama'); //lo que me manda el controller de ingreso stock
        $cantidad = $request->get('cantidad'); //igual que arriba
        
        $user = $this->getUser();
        $userEntity = $entityManager->getRepository(\App\Entity\User::class)->find($user->getId());

        // Utilizo findOneBy en lugar de findBy para obtener una única entidad, si no me devuelve un array
        $ramaEntity = $entityManager->getRepository(Rama::class)->findOneBy(['rama' => $rama]);

        $stock = new Stock();
        $form = $this->createForm(StockType::class, $stock);
        $stock->setFechaActualizacion(new \DateTime());
        $form->handleRequest($request);
        $stock->setRamaIdRama($ramaEntity);

        if ($form->isSubmitted() && $form->isValid()) {
            
            $stock->setUser($userEntity);
            $stock->setStockAdministrativo($cantidad);
            $stock->setStockFisico($cantidad);
            
        
    

            $entityManager->persist($stock);
            $entityManager->flush();

            return $this->redirectToRoute('app_stock_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('stock/new.html.twig', [
            'stock' => $stock,
            'form' => $form,
        ]);
    }

    #[Route('/{idStock}', name: 'app_stock_show', methods: ['GET'])]
    public function show(Stock $stock,EntityManagerInterface $em): Response
    {
        $rama = $stock->getRamaIdRama();

        $ingresos = $em->getRepository(IngresoStock::class)->findBy([
            'ramaIdRama' => $rama
        ], ['fechaIngreso' => 'DESC']);
    
        $egresos = $em->getRepository(EgresoStock::class)->findBy([
            'ramaIdRama' => $rama
        ], ['fechaEgreso' => 'DESC']);
    
        return $this->render('stock/show.html.twig', [
            'stock' => $stock,
            'ingresos' => $ingresos,
            'egresos' => $egresos
        ]);
    }

    #[Route('/{idStock}/edit', name: 'app_stock_edit', methods: ['GET', 'POST'])]
    public function edit(Request $request, Stock $stock, EntityManagerInterface $entityManager): Response
    {
        $form = $this->createForm(StockType::class, $stock);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->flush();

            return $this->redirectToRoute('app_stock_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('stock/edit.html.twig', [
            'stock' => $stock,
            'form' => $form,
        ]);
    }

    #[Route('/{idStock}', name: 'app_stock_delete', methods: ['POST'])]
    public function delete(Request $request, Stock $stock, EntityManagerInterface $entityManager): Response
    {
        if ($this->isCsrfTokenValid('delete'.$stock->getIdStock(), $request->request->get('_token'))) {
            $entityManager->remove($stock);
            $entityManager->flush();
        }

        return $this->redirectToRoute('app_stock_index', [], Response::HTTP_SEE_OTHER);
    }

    //tiene que juntar todos los ingresos y egresos de un mismo stock
    
}
