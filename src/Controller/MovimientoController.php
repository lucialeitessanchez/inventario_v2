<?php

namespace App\Controller;

use App\Entity\Movimiento;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\Routing\Annotation\Route;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;

#[Route(path: '/movimiento')]
class MovimientoController extends AbstractController {

    #[Route('/', name: 'app_index_movimiento', methods: ['GET'])]
    public function index(EntityManagerInterface $entityManager): Response {
        $movimientos = $entityManager
                ->getRepository(Movimiento::class)
                //->findAll();
                ->findBy(array(), array('bienIdBien' => 'DESC'));

        return $this->render('movimiento/index.html.twig', [
                    'movimientos' => $movimientos,
        ]);
    }
/*
//-------------------------------------------------------------
    #[Route('/reimprimir/{idMovimiento}', name: 'app_reimprimir_comprobante', methods: ['GET'], requirements: ['idMovimiento' => '\d+'])]
    public function reimprimir(Request $request, $idMovimiento, EntityManagerInterface $entityManager): Response {
        
    
        
    }
*/
}
