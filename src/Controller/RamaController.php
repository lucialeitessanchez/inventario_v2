<?php

namespace App\Controller;

use App\Entity\Rama;
use App\Form\RamaType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

#[Route('/rama')]
class RamaController extends AbstractController
{
    #[Route('/', name: 'app_rama_index', methods: ['GET'])]
    public function index(EntityManagerInterface $entityManager): Response
    {
        $ramas = $entityManager
            ->getRepository(Rama::class)
            ->findAll();

        return $this->render('rama/index.html.twig', [
            'ramas' => $ramas,
        ]);
    }

    #[Route('/new', name: 'app_rama_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response
    {
        $rama = new Rama();
        $form = $this->createForm(RamaType::class, $rama);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->persist($rama);
            $entityManager->flush();

            return $this->redirectToRoute('app_rama_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('rama/new.html.twig', [
            'rama' => $rama,
            'form' => $form,
        ]);
    }

    #[Route('/{idRama}', name: 'app_rama_show', methods: ['GET'])]
    public function show(Rama $rama): Response
    {
        return $this->render('rama/show.html.twig', [
            'rama' => $rama,
        ]);
    }

    #[Route('/{idRama}/edit', name: 'app_rama_edit', methods: ['GET', 'POST'])]
    public function edit(Request $request, Rama $rama, EntityManagerInterface $entityManager): Response
    {
        $form = $this->createForm(RamaType::class, $rama);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->flush();

            return $this->redirectToRoute('app_rama_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('rama/edit.html.twig', [
            'rama' => $rama,
            'form' => $form,
        ]);
    }

    #[Route('/{idRama}', name: 'app_rama_delete', methods: ['POST'])]
    public function delete(Request $request, Rama $rama, EntityManagerInterface $entityManager): Response
    {
        if ($this->isCsrfTokenValid('delete'.$rama->getIdRama(), $request->request->get('_token'))) {
            $entityManager->remove($rama);
            $entityManager->flush();
        }

        return $this->redirectToRoute('app_rama_index', [], Response::HTTP_SEE_OTHER);
    }
}
