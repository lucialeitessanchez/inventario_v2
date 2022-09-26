<?php

namespace App\Controller;

use App\Entity\Bien;
use App\Entity\Tipo;
use App\Entity\Rama;
use App\Entity\Asignacion;
use App\Entity\Responsable;
use App\Entity\TipoMovimiento;
use App\Entity\Movimiento;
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

        // los que son del formulario 
        // $asignacion
        // los que no son del formulario es decir estan sueltos
        // POST -> $request->request->get('campo');
        // GET -> $request->query->get('campo');
        // POST|GET -> $request->get('campo');

        $data = $request->request->all();

        $data1 = $request->query->all();

        $usuario_lista = $request->get('lista_usuario');

//        var_dump($request->request->all());
        //       var_dump($request->query->all());
        var_dump($data);
        //$data['asignacion']['fechaAsignacion']
        //var_dump($data1);
        //var_dump($data['codigoBien']);
        //die();
        if ($form->isSubmitted() && $form->isValid()) {

            if ($request->request->get('lista_usuario')) {
                $fechaMovimiento = new \DateTime($data['asignacion']['fechaAsignacion']);
                var_dump($request->request->get('lista_usuario'));
                var_dump($request->query->get('lista_usuario'));
                //var_dump($form['fechaAsignacion']->getData());

                $tipoMovimiento = $entityManager->getRepository(TipoMovimiento::class)->find(2);
                $bien = $entityManager->getRepository(Bien::class)->find($data['codigoBien']);
                $oficina = $entityManager->getRepository(Oficina::class)->find($data['asignacion']['idOficina']);
                //   $respoPlanta=$entityManager->getRepository(Responsable::class)->find(3);
                //   $respoFunc=$entityManager->getRepository(Responsable::class)->find(1);

                $movimiento = new Movimiento();
                $movimiento->setTipoMovimientoIdtipoMovimiento($tipoMovimiento);
                $movimiento->setEstadoBien('ACTIVO');
                $movimiento->setBienIdBien($bien);
                $movimiento->setOficinaIdOficina($data['asignacion']['idOficina']);
                $movimiento->setUbicacionIdUbicacion($oficina->getUbicacionIdUbicacion()->getIdUbicacion());
                $movimiento->setFechaMovimiento($fechaMovimiento);
                $movimiento->setUsuarioAlta('usuarioprueba');
                $movimiento->setFechaAlta(new \DateTime());
                //$movimiento->setResponsableIdResponsablePlanta($respoPlanta);
                //$movimiento->setResponsableIdResponsableFunc($respoFunc);


                $movimiento->setObservacion('pruebo asignacion');
                $entityManager->persist($movimiento);
                $entityManager->flush();
                var_dump($movimiento);

                $entityManager->persist($asignacion);
                //$entityManager->flush();
            }

            //  $entityManager->persist($asignacion);
            //    $entityManager->flush();

            return $this->redirectToRoute('app_asignacion_new', [], Response::HTTP_SEE_OTHER);
        }
        return $this->render('asignacion/new.html.twig', array('form' => $form->createView()));
        /* return $this->renderForm('asignacion/new.html.twig', [
          'asignacion' => $asignacion,
          'form' => $form,
          'arr_usuario'=>$arr_usuario

          ]); */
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
    public function ubicacionOficina(Request $request, $idOficina, EntityManagerInterface $entityManager): Response {

        $oficina = $entityManager->getRepository(Oficina::class)->find($idOficina);

        $ubicacion = $entityManager->getRepository(Ubicacion::class)->find($oficina->getUbicacionIdUbicacion());

        $ubicacion_text = $ubicacion->getCalle() . " " . $ubicacion->getNro();

        return new JsonResponse($ubicacion_text);
    }

    #[Route('/buscabien/{idBien}', name: 'app_busca_bien', methods: ['GET'], requirements: ['idBien' => '\d+'])]
    public function buscaBien(Request $request, $idBien, EntityManagerInterface $entityManager): Response {

        $bienDatos = $entityManager->getRepository(Bien::class)->find($idBien);
        if (isset($bienDatos)) {
            if ($bienDatos->getRamaIdRama()) {

                $rama = $entityManager->getRepository(Rama::class)->find($bienDatos->getRamaIdRama());
                $rama_desc = $rama->getRama();

                $tipo = $entityManager->getRepository(Tipo::class)->find($rama->getTipoIdTipo());
                $tipo_desc = $tipo->getNombreTipo();
            }
            $dato['tipo'] = $tipo_desc;
            $dato['rama'] = $rama_desc;
            $dato['marca'] = $bienDatos->getMarca();
            $dato['modelo'] = $bienDatos->getModelo();
            $dato['color'] = $bienDatos->getColor();
            $dato['nro_serie'] = $bienDatos->getNroSerie();
            $dato['nro_imei'] = $bienDatos->getNroImei();
            $dato['nro_sari'] = $bienDatos->getNroSari();
            $dato['estado'] = $bienDatos->getEstado();
            $dato['descripcion_observacion'] = $bienDatos->getDescripcionObservacion();
        }
        return new JsonResponse($dato);
    }

}
