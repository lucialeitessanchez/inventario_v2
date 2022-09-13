<?php

namespace App\Controller;

use App\Entity\Bien;
use App\Entity\Tipo;
use App\Entity\Asignacion;
use App\Entity\Responsable;
use App\Entity\ResponsableArea;
use App\Entity\Oficina;
use App\Entity\Ubicacion;
use App\Form\AsignacionType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;
use Symfony\Component\HttpFoundation\JsonResponse;

#[Route('/asignacion')]
class AsignacionController extends AbstractController {

    #[Route('/new', name: 'app_asignacion_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager): Response {

        $asignacion = new Asignacion();
        $form = $this->createForm(AsignacionType::class, $asignacion);
        $form->handleRequest($request);
        $usuario = ' -';
        //$data = $request->request->get('form');
        //$data = $request->getContent('form');
        //$data=$form['usuario']->getData();

        if ($form->isSubmitted() && $form->isValid()) {
            if ($form->get('agregar')->isClicked()) {
                var_dump($form);
                die();
                //$usuario.=$usuario.",".$data['usuario'];
            } else {
                $entityManager->persist($asignacion);
                $entityManager->flush();

                return $this->redirectToRoute('app_asignacion_index', [], Response::HTTP_SEE_OTHER);
            }
        }

        return $this->renderForm('asignacion/new.html.twig', [
                    'asignacion' => $asignacion,
                    'form' => $form,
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
    //#[Route('/ramas/tipo/{idTipo}', name: 'app_ramas_de_tipo', methods: ['GET'], requirements:['idTipo'=>'\d+'])]

    #[Route('/ubicacion/{idOficina}', name: 'app_ubicacion_oficina', methods: ['GET'], requirements: ['idOficina' => '\d+'])]
    public function ubicacionOficina(Request $request, EntityManagerInterface $entityManager): Response {

        $oficina = new Oficina();
        $oficina = $entityManager->getRepository(Oficina::class)->find('idOficina');

        $ubicacion = new Ubicacion();
        $ubicacion = $entityManager->getRepository(Ubicacion::class)->find($oficina->getUbicacionIdUbicacion());

        $ubicacion_text = $ubicacion->getCalle() . " " . $ubicacion->getNro();

        return new JsonResponse($ubicacion_text);
        ;
    }

}
