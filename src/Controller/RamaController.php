<?php

namespace App\Controller;

use App\Entity\Rama;
use App\Entity\Responsable;
use App\Entity\Stock;
use App\Entity\Tipo;
use App\Entity\User;
use App\Form\RamaStockType;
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

    //para stock
    #[Route('/rama/nueva', name: 'rama_nueva')]
    public function nueva(Request $request, EntityManagerInterface $em): Response
    {
        $usuario = $this->getUser(); // usuario de la sesión
        $user = $em->getRepository(User::class)->find($usuario->getId());
        $tipoC = $em->getRepository(Tipo::class)->findOneBy([
            'nombreTipo' => 'Bienes consumibles'
        ]);
        $form = $this->createForm(RamaStockType::class); //el form que se creo para mezclar el alta rama con stock

        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {

            $data = $form->getData();
            $responsable = $em->getRepository(Responsable::class)->find($data['responsable']);
            
            // Crear Rama
            $rama = new Rama();
            $rama->setRama($data['rama']);
            $rama->setUnidadMedida($data['unidadMedida']);
            $rama->setSubClasificacion($data['subClasificacion']);
            $rama->setTipoIdTipo($tipoC);
            $em->persist($rama);

            // Crear Stock
            $stock = new Stock();
            $stock->setFechaActualizacion(new \DateTime());
            $stock->setRamaIdRama($rama);
            $stock->setStockAdministrativo($data['stockAdministrativo']);
            $stock->setStockFisico($data['stockFisico']);
            $stock->setStockMinimo($data['stockMinimo']);
            $stock->setFechaStock($data['fechaStock']);
            $stock->setResponsableIdResponsable($responsable);
            $stock->setUser($user);
            $em->persist($stock);

            $em->flush();

            return $this->redirectToRoute('app_stock_index');
        }

        return $this->render('stock/newitem.html.twig', [
            'form' => $form->createView()
        ]);
    }
}
