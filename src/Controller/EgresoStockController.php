<?php

namespace App\Controller;

use App\Entity\EgresoStock;
use App\Entity\Rama;
use App\Entity\Stock;
use App\Entity\User;
use App\Form\EgresoStockType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

#[Route('/egreso/stock')]
class EgresoStockController extends AbstractController
{
    #[Route('/', name: 'app_egreso_stock_index', methods: ['GET'])]
    public function index(EntityManagerInterface $entityManager): Response
    {
        $egresoStocks = $entityManager
            ->getRepository(EgresoStock::class)
            ->findAll();

        return $this->render('egreso_stock/index.html.twig', [
            'egreso_stocks' => $egresoStocks,
        ]);
    }

    #[Route('/{idRam}/nuevoEgreso', name: 'app_egreso_stock_nuevo', methods: ['GET', 'POST'])]
    public function nuevo(Request $request, EntityManagerInterface $entityManager, $idRam): Response
    {
        $egresoStock = new EgresoStock();
        $form = $this->createForm(EgresoStockType::class, $egresoStock);
        $form->handleRequest($request);
    
        $rama = $entityManager->getRepository(Rama::class)->findOneBy(['rama' => $idRam]);
    
        if (!$rama) {
            throw $this->createNotFoundException("No se encontró la rama con nombre $idRam");
        }
    
        if ($form->isSubmitted() && $form->isValid()) {
            $egresoStock->setRamaIdRama($rama);
    
            $user = $this->getUser();
            $userEntity = $entityManager->getRepository(\App\Entity\User::class)->find($user->getId());
            $egresoStock->setUsuarioAlta($userEntity);
    
            $entityManager->persist($egresoStock);
            $entityManager->flush();
    
            // buscar stock por rama (no por string)
            $stock = $entityManager->getRepository(Stock::class)->findOneBy(['ramaIdRama' => $rama]);
            if ($stock) {
                $stock->setStockAdministrativo($stock->getStockAdministrativo() - $egresoStock->getCantidadEgreso());
                $stock->setStockFisico($stock->getStockFisico() - $egresoStock->getCantidadEgreso());
                $stock->setFechaActualizacion(new \DateTime());
                $entityManager->flush();
    
                $stocks = $entityManager->getRepository(Stock::class)->findAll();
    
                return $this->render('stock/index.html.twig', [
                    'stocks' => $stocks,
                ]);
            } else {
                return $this->redirectToRoute('app_stock_new', [
                    'idRama' => $rama->getIdRama(),
                    'cantidad' => $egresoStock->getCantidadEgreso()
                ], Response::HTTP_SEE_OTHER);
            }
        }
    
        return $this->renderForm('egreso_stock/nuevoEgreso.html.twig', [
            'egreso_stock' => $egresoStock,
            'idRama' => $rama->getIdRama(), //pasa el ID numérico
            'form' => $form,
        ]);
    }

    #[Route('/{idEgresoStock}', name: 'app_egreso_stock_show', methods: ['GET'])]
    public function show(EgresoStock $egresoStock): Response
    {
        return $this->render('egreso_stock/show.html.twig', [
            'egreso_stock' => $egresoStock,
        ]);
    }

    #[Route('/{idEgresoStock}/edit', name: 'app_egreso_stock_edit', methods: ['GET', 'POST'])]
    public function edit(Request $request, EgresoStock $egresoStock, EntityManagerInterface $entityManager): Response
    {
        $form = $this->createForm(EgresoStockType::class, $egresoStock);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->flush();

            return $this->redirectToRoute('app_egreso_stock_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('egreso_stock/edit.html.twig', [
            'egreso_stock' => $egresoStock,
            'form' => $form,
        ]);
    }

    #[Route('/{idEgresoStock}', name: 'app_egreso_stock_delete', methods: ['POST'])]
    public function delete(Request $request, EgresoStock $egresoStock, EntityManagerInterface $entityManager): Response
    {
        if ($this->isCsrfTokenValid('delete'.$egresoStock->getIdEgresoStock(), $request->request->get('_token'))) {
            $entityManager->remove($egresoStock);
            $entityManager->flush();
        }

        return $this->redirectToRoute('app_egreso_stock_index', [], Response::HTTP_SEE_OTHER);
    }
}
