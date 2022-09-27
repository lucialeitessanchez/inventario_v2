<?php

namespace App\Service;

use Doctrine\ORM\EntityManagerInterface;
use App\Entity\Bien;
use App\Entity\Movimiento;
use App\Entity\Asignacion;
use App\Entity\TipoMovimiento;
use App\Entity\Oficina;
use App\Entity\Ubicacion;
use App\Entity\Usuario;

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

class ObtenerDatosBien {

    private $entityManager;

    function __construct(EntityManagerInterface $entityManager) {
        $this->entityManager = $entityManager;
    }

// -------------------------------------------------------------------
    public function getUbicacionOficina($idOficina) {

        //$actoHasComponente = $this->em->getRepository(ActoadministrativoHasComponente::class)->findBy(array('actoadministrativoIdactoadministrativo' => $id));
        $oficina = $this->entityManager->getRepository(Oficina::class)->find($idOficina);

        $ubicacion = $this->entityManager->getRepository(Ubicacion::class)->find($oficina->getUbicacionIdUbicacion());

        $ubicacion_text = $ubicacion->getCalle() . " " . $ubicacion->getNro();

        return new JsonResponse($ubicacion_text);
    }

// -------------------------------------------------------------------

    public function getDatosBien($idBien) {

        $bien = $this->entityManager->getRepository(Bien::class)->find($idBien);

        if ($bien->getUltimoIdMovimiento()) {
            //datos de ultimo movimiento, responsable, oficina, ubicacion,fecha)
            $movimiento = $this->entityManager->getRepository(Movimiento::class)->find($bien->getUltimoIdMovimiento());
//responsables
            $respoPlanta = $movimiento->getResponsableIdResponsablePlanta();
            $respoFunc = $movimiento->getResponsableIdResponsableFunc();
            $tipo_movimiento = $movimiento->getTipoMovimientoIdtipoMovimiento();
//oficina - ubicacion
            $oficina = $this->entityManager->getRepository(Oficina::class)->find($movimiento->getOficinaIdOficina());
            $ubicacion = $this->entityManager->getRepository(Ubicacion::class)->find($oficina->getUbicacionIdUbicacion());
            $ubicacion_text = $ubicacion->getCalle() . " " . $ubicacion->getNro();
        
//usuarios asignados
            $usuarios=$this->entityManager->getRepository(Usuario::Class)->findBy(array('movimientoIdMovimiento'=>$bien->getUltimoIdMovimiento()));
            
        }
        
    }

}
