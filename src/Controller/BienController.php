<?php

namespace App\Controller;

use App\Entity\Bien;
use App\Entity\Rama;
use App\Entity\Tipo;
use App\Form\BienType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;


use Doctrine\Persistence\ManagerRegistry;
#[Route('/bien')]
class BienController extends AbstractController {

    #[Route('/', name: 'app_bien_index', methods: ['GET'])]
    public function index(EntityManagerInterface $entityManager): Response {
        $biens = $entityManager
                ->getRepository(Bien::class)
                ->findAll();

        return $this->render('bien/index.html.twig', [
                    'biens' => $biens,
        ]);
    }

     /**
     * Registra una instacia de respuesta
     * 
     * @param Request $request Solicitud
     * @param EntityManagerInterface $entityManager Entity Manager
     * @param ManagerRegistry $doctrine 
     * 
     * @return Response Objeto JsonResponse
     */
    #[Route('/ramas/tipo/{idTipo}', name: 'app_ramas_de_tipo', methods: ['GET'], requirements:['idTipo'=>'\d+'])]
    public function ramasTipo(Request $request,$idTipo,EntityManagerInterface $entityManager,ManagerRegistry $doctrine): Response 
    {
     $ramas= $entityManager->getRepository(Rama::class)->findBy(['tipoIdTipo' => $idTipo ]);    
        
       return $this->json(['lo que recibo de tipo'=> $ramas]);
    }

    #[Route('/new', name: 'app_bien_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response {

        $bien = new Bien();
        $form = $this->createForm(BienType::class, $bien);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->persist($bien);
            $entityManager->flush();

            return $this->redirectToRoute('app_bien_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('bien/new.html.twig', [
                    'bien' => $bien,
                    'form' => $form,
        ]);
    }

    #[Route('/{idBien}/show', name: 'app_bien_show', methods: ['GET'])]
    public function show(Bien $bien): Response {
        return $this->render('bien/show.html.twig', [
                    'bien' => $bien,
        ]);
    }

    #[Route('/{idBien}/edit', name: 'app_bien_edit', methods: ['GET', 'POST'])]
    public function edit(Request $request, Bien $bien, EntityManagerInterface $entityManager): Response {
        $form = $this->createForm(BienType::class, $bien);
        $form->handleRequest($request);

        $data = $request->request->get('form');
        var_dump($data);
        die();
        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager->flush();

            return $this->redirectToRoute('app_bien_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('bien/edit.html.twig', [
                    'bien' => $bien,
                    'form' => $form,
        ]);
    }

    #[Route('/{idBien}/delete', name: 'app_bien_delete', methods: ['POST'])]
    public function delete(Request $request, Bien $bien, EntityManagerInterface $entityManager): Response {
        if ($this->isCsrfTokenValid('delete' . $bien->getIdBien(), $request->request->get('_token'))) {
            $entityManager->remove($bien);
            $entityManager->flush();
        }

        return $this->redirectToRoute('app_bien_index', [], Response::HTTP_SEE_OTHER);
    }

}
