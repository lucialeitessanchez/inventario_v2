<?php

namespace App\Controller;

use App\Entity\Reparador;
use App\Form\ReparadorType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

#[Route('/reparador')]
class ReparadorController extends AbstractController

{
    
    #[Route('/', name: 'app_reparador_index', methods: ['GET'])]
    public function index(EntityManagerInterface $entityManager): Response
    {
        $reparadores = $entityManager
            ->getRepository(Reparador::class)
            ->findAll();

        return $this->render('reparador/index.html.twig', [
            'reparadores' => $reparadores,
        ]);
    }
//---------------------------------------------------------------------------
    #[Route('/new', name: 'app_reparador_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response
    {
        $reparador = new Reparador();
        $form = $this->createForm(ReparadorType::class, $reparador);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->persist($reparador);
            $entityManager->flush();

            return $this->redirectToRoute('app_reparador_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('reparador/new.html.twig', [
            'reparador' => $reparador,
            'form' => $form,
        ]);
    }
//------------------------------------------------------------------------------
    #[Route('/{idReparador}', name: 'app_reparador_show', methods: ['GET'])]
    public function show(Reparador $reparador): Response
    {
        return $this->render('reparador/show.html.twig', [
            'reparador' => $reparador,
        ]);
    }
//------------------------------------------------------------------------------
    #[Route('/{idReparador}/edit', name: 'app_reparador_edit', methods: ['GET', 'POST'])]
    public function edit(Request $request, Reparador $reparador, EntityManagerInterface $entityManager): Response
    {
        $form = $this->createForm(ReparadorType::class, $reparador);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->flush();

            return $this->redirectToRoute('app_reparador_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('reparador/edit.html.twig', [
            'reparador' => $reparador,
            'form' => $form,
        ]);
    }

    
}
