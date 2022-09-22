<?php

namespace App\Controller;

use App\Entity\Bien;
use App\Entity\Tipo;
use App\Entity\Rama;
use App\Entity\Asignacion;
use App\Entity\Responsable;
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
        
        $data = $request->request->get('form');
        //$data = $request->getContent('form');
        //$data=$form['usuario']->getData();
         $data = $request->request->get('form');
        var_dump($data);
        //die();
         $usuario_lista = $request->request->get('lista_usuario');
       
         
        if ($form->isSubmitted()&& $form->isValid() ) {
            
         
            if($request->request->get('lista_usuario')){
                
                echo $request->request->get('lista_usuario');
                die();
            }
            
          //  $entityManager->persist($asignacion);
        //    $entityManager->flush();

            return $this->redirectToRoute('app_asignacion_index',array('lista_usuarios'=>''), Response::HTTP_SEE_OTHER);
        }
        return $this->render('asignacion/new.html.twig', array('form' => $form->createView(), 'lista_usuarios' => ''));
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
