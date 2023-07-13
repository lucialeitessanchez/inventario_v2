<?php

namespace App\Controller;

use App\Entity\Oficina;
use App\Entity\Area;
use App\Entity\Ubicacion;
use App\Form\OficinaType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;
use Sensio\Bundle\FrameworkExtraBundle\Configuration\IsGranted;
 /**
    * @IsGranted("ROLE_JERARQUICO")
    */
#[Route('/oficina')]
class OficinaController extends AbstractController
{
   
    #[Route('/', name: 'app_oficina_index', methods: ['GET'])]
    public function index(EntityManagerInterface $entityManager): Response
    {
        $oficinas = $entityManager
            ->getRepository(Oficina::class)
            ->findAll();

        return $this->render('oficina/index.html.twig', [
            'oficinas' => $oficinas,
        ]);
    }

    #[Route('/new', name: 'app_oficina_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response
    {
        $oficina = new Oficina();
        $form = $this->createForm(OficinaType::class, $oficina);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->persist($oficina);
            $entityManager->flush();

            return $this->redirectToRoute('app_oficina_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('oficina/new.html.twig', [
            'oficina' => $oficina,
            'form' => $form,
        ]);
    }

    #[Route('/{idOficina}', name: 'app_oficina_show', methods: ['GET'])]
    public function show(Oficina $oficina): Response
    {
        return $this->render('oficina/show.html.twig', [
            'oficina' => $oficina,
        ]);
    }

    #[Route('/{idOficina}/edit', name: 'app_oficina_edit', methods: ['GET', 'POST'])]
    public function edit(Request $request, Oficina $oficina, EntityManagerInterface $entityManager): Response
    {
        $form = $this->createForm(OficinaType::class, $oficina);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->flush();

            return $this->redirectToRoute('app_oficina_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('oficina/edit.html.twig', [
            'oficina' => $oficina,
            'form' => $form,
        ]);
    }

    #[Route('/{idOficina}', name: 'app_oficina_delete', methods: ['POST'])]
    public function delete(Request $request, Oficina $oficina, EntityManagerInterface $entityManager): Response
    {
        if ($this->isCsrfTokenValid('delete'.$oficina->getIdOficina(), $request->request->get('_token'))) {
            $entityManager->remove($oficina);
            $entityManager->flush();
        }

        return $this->redirectToRoute('app_oficina_index', [], Response::HTTP_SEE_OTHER);
    }
}
