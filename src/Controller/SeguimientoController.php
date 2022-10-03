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
use App\Entity\Usuario;
use App\Service\ObtenerDatosBien;
use App\Form\AsignacionType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;
use Symfony\Component\HttpFoundation\JsonResponse;


#[Route('/reporte')]
class SeguimientoController extends AbstractController {

    #[Route('/ejemploReporte', name: 'app_ejemplo_reporte', methods: ['GET', 'POST'])]
    public function ejemploReport(Request $request, EntityManagerInterface $entityManager): Response {

       return $this->renderForm('vistas/ejemploReportes.html.twig',[]);
       
        /* return $this->renderForm('asignacion/new.html.twig', [
          'asignacion' => $asignacion,
          'form' => $form,
          'arr_usuario'=>$arr_usuario

          ]); */
    }
// -------------------------------------------------------------------

}
