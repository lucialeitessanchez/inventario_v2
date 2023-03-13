<?php

namespace App\Controller;

use App\Entity\Tipo;
use App\Form\TipoType;
use Doctrine\ORM\EntityManagerInterface;
use Sensio\Bundle\FrameworkExtraBundle\Configuration\IsGranted;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

 /**
    * @IsGranted("ROLE_ADMIN")
    */
#[Route('/tipo')]
class TipoController extends AbstractController
{
    #[Route('/', name: 'app_tipo_index', methods: ['GET'])]
    public function index(EntityManagerInterface $entityManager): Response
    {
        $tipos = $entityManager
            ->getRepository(Tipo::class)
            ->findAll();

        return $this->render('tipo/index.html.twig', [
            'tipos' => $tipos,
        ]);
    }

    #[Route('/new', name: 'app_tipo_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response
    {
        $tipo = new Tipo();
        $form = $this->createForm(TipoType::class, $tipo);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->persist($tipo);
            $entityManager->flush();

            return $this->redirectToRoute('app_tipo_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('tipo/new.html.twig', [
            'tipo' => $tipo,
            'form' => $form,
        ]);
    }

    #[Route('/{idTipo}', name: 'app_tipo_show', methods: ['GET'])]
    public function show(Tipo $tipo): Response
    {
        return $this->render('tipo/show.html.twig', [
            'tipo' => $tipo,
        ]);
    }

    #[Route('/{idTipo}/edit', name: 'app_tipo_edit', methods: ['GET', 'POST'])]
    public function edit(Request $request, Tipo $tipo, EntityManagerInterface $entityManager): Response
    {
        $form = $this->createForm(TipoType::class, $tipo);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->flush();

            return $this->redirectToRoute('app_tipo_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('tipo/edit.html.twig', [
            'tipo' => $tipo,
            'form' => $form,
        ]);
    }

    #[Route('/{idTipo}', name: 'app_tipo_delete', methods: ['POST'])]
    public function delete(Request $request, Tipo $tipo, EntityManagerInterface $entityManager): Response
    {
        if ($this->isCsrfTokenValid('delete'.$tipo->getIdTipo(), $request->request->get('_token'))) {
            $entityManager->remove($tipo);
            $entityManager->flush();
        }

        return $this->redirectToRoute('app_tipo_index', [], Response::HTTP_SEE_OTHER);
    }
}
