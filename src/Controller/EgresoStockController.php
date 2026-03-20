<?php

namespace App\Controller;

use App\Entity\EgresoStock;
use App\Entity\Rama;
use App\Entity\Stock;
use App\Entity\User;
use App\Form\EgresoStockType;
use App\Service\AlertaService;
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
    public function nuevo(Request $request, EntityManagerInterface $entityManager, int $idRam, AlertaService $alertaService): Response
    {
        $egresoStock = new EgresoStock();
        $form = $this->createForm(EgresoStockType::class, $egresoStock);
        $form->handleRequest($request);
    
        //buscar rama por ID
        $rama = $entityManager->getRepository(Rama::class)->find($idRam);
    
        if (!$rama) {
            throw $this->createNotFoundException("No se encontró la rama con id $idRam");
        }
    
        //buscar stock UNA sola vez
        $stock = $entityManager->getRepository(Stock::class)
            ->findOneBy(['ramaIdRama' => $rama]);
    
        if ($form->isSubmitted() && $form->isValid()) {
    
            $cantidadEgreso = $egresoStock->getCantidadEgreso();
    
            
    
            // setear relaciones
            $egresoStock->setRamaIdRama($rama);
    
            $user = $this->getUser();
            $userEntity = $entityManager->getRepository(\App\Entity\User::class)->find($user->getId());
            $egresoStock->setUsuarioAlta($userEntity);
    
            $entityManager->persist($egresoStock);
            $entityManager->flush();
            
            $nuevoStock = $stock->getStockFisico() - $cantidadEgreso;

            
            // actualizar stock
            if ($stock) {
                // NO permitir negativo
                if ($nuevoStock < 0) {
                    $this->addFlash('error', 'No hay stock suficiente para realizar el egreso.');
                    return $this->redirectToRoute('app_stock_index');
                }

                // ALERTA si queda en mínimo o por debajo del mínimo
                if ($nuevoStock <= $stock->getStockMinimo()) {
                    $this->addFlash('warning', 'El stock ha alcanzado o está por debajo del mínimo. Se recomienda reposición.');
                    $alertaService->enviarAlertaStockBajo( //llama al servicio para enviar mail de alerta
                        $rama->getRama(),
                        $nuevoStock
                    );
                }
            
                $stock->setStockAdministrativo($stock->getStockAdministrativo() - $cantidadEgreso);
                $stock->setStockFisico($stock->getStockFisico() - $cantidadEgreso);
                $stock->setFechaActualizacion(new \DateTime());
    
                $entityManager->flush();
    
                return $this->redirectToRoute('app_stock_index');
            } else {
                return $this->redirectToRoute('app_stock_new', [
                    'idRama' => $rama->getIdRama(),
                    'cantidad' => $cantidadEgreso
                ], Response::HTTP_SEE_OTHER);
            }
        }
    
        return $this->renderForm('egreso_stock/nuevoEgreso.html.twig', [
            'egreso_stock' => $egresoStock,
            'form' => $form,
            'idRama' => $idRam,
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
