<?php

namespace App\Service;

use Doctrine\ORM\EntityManagerInterface;
use App\Entity\Bien;
use App\Entity\Movimiento;
use App\Entity\Asignacion;
use App\Entity\Prestamo;
use App\Entity\BiDaniado;
use App\Entity\EnvioReparacion;
//use App\Entity\TipoMovimiento;
use App\Entity\Rama;
use App\Entity\Oficina;
use App\Entity\Ubicacion;
use App\Entity\Usuario;
use Symfony\Component\HttpFoundation\JsonResponse;

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

class ObtenerDatosMovimiento {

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

    public function getDatosMovimiento($idMovimiento) {

        //$bien = $this->entityManager->getRepository(Bien::class)->find($idBien);
        $movimiento = $this->entityManager->getRepository(Movimiento::class)->find($idMovimiento);

        if ($movimiento->getIdMovimiento()) {
            $bien = $this->entityManager->getRepository(Bien::class)->find($movimiento->getBienIdBien());

//responsables
            $respoPlanta = $movimiento->getResponsableIdResponsablePlanta();
            $respoFunc = $movimiento->getResponsableIdResponsableFunc();
            $tipo_movimiento = $movimiento->getTipoMovimientoIdtipoMovimiento();
//oficina - ubicacion
            $oficina = $this->entityManager->getRepository(Oficina::class)->find($movimiento->getOficinaIdOficina());
            $ubicacion = $this->entityManager->getRepository(Ubicacion::class)->find($oficina->getUbicacionIdUbicacion());
            $ubicacion_text = $ubicacion->getCalle() . " " . $ubicacion->getNro();

//usuarios asignados
            $usuarios = $this->entityManager->getRepository(Usuario::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));
            $arr_bien['idBien'] = $bien->getIdBien();

            $arr_bien['nro_comp'] = $idMovimiento;
            $arr_bien['fecha_mov'] = $movimiento->getFechaMovimiento()->format("d-m-Y");
            $arr_bien['tipo_mov'] = $movimiento->getTipoMovimientoIdtipoMovimiento()->getIdTipoMovimiento();
            $arr_bien['movimiento'] = $movimiento->getTipoMovimientoIdtipoMovimiento()->getMovimiento();
            $arr_bien['oficina'] = $oficina->getNombreOficina();
            $arr_bien['idoficina'] = $oficina->getIdOficina();
            $arr_bien['ubicacion'] = $oficina->getUbicacionIdUbicacion()->getCalle() . " " . $oficina->getUbicacionIdUbicacion()->getNro();
            $arr_bien['responsableplanta'] = '';
            $arr_bien['responsableplanta'] = '';
            if ($movimiento->getResponsableIdResponsablePlanta()) {
                $arr_bien['responsableplanta'] = $respoPlanta->getNombre();
                $arr_bien['idresponsableplanta'] = $respoPlanta->getIdResponsable();
            }
            if ($movimiento->getResponsableIdResponsableFunc()) {
                $arr_bien['responsablefunc'] = $respoFunc->getNombre();
                $arr_bien['idresponsablefunc'] = $respoFunc->getIdResponsable();
                $arr_bien['area'] = $respoFunc->getAreaIdArea()->getArea();
            }
            $rama = $this->entityManager->getRepository(Rama::class)->find($bien->getRamaIdRama());
            $arr_bien['codigo'] = $rama->getTipoIdTipo()->getIdTipo() . "-" . $rama->getIdRama() . "-" . $bien->getIdBien();

            //descripcion del bien
            $tipoDesc = $rama->getTipoIdTipo()->getNombreTipo();
            $ramaDesc = $rama->getRama();
            $arr_bien['tipo'] = $tipoDesc;
            $arr_bien['rama'] = $ramaDesc;
            $arr_bien['descripcion'] = $tipoDesc . " " . $ramaDesc;
            $arr_bien['marca'] = $bien->getMarca();
            $arr_bien['modelo'] = $bien->getModelo();
            $arr_bien['nroserie'] = $bien->getNroSerie();
            $arr_bien['nroimei'] = $bien->getNroImei();
            $arr_bien['nrosari'] = $bien->getNroSari();
            $arr_bien['detalle'] = $bien->getDescripcionObservacion();
            $tipoMov = $movimiento->getTipoMovimientoIdtipoMovimiento()->getIdTipoMovimiento();
            switch ($movimiento->getTipoMovimientoIdtipoMovimiento()->getIdTipoMovimiento()) {
                case 2:

                    $asignacion = $this->entityManager->getRepository(Asignacion::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));
                    foreach ($asignacion as $value) {
                        $arr_bien['observacion'] = $value->getObservacion();
                        $arr_bien['quienentrego'] = $value->getApenomQuienEntrego();
                        //$arr_bien['quienrecibio'] = null;
                        if ($value->getApenomReceptorFirmante())
                            $arr_bien['quienrecibio'] = $value->getApenomReceptorFirmante();
                    }

                    break;
                case 3:
                    $prestamo = $this->entityManager->getRepository(Prestamo::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));
                    foreach ($prestamo as $value) {
                        $arr_bien['observacion'] = $value->getObservacion();
                        $arr_bien['quienentrego'] = $value->getApenomQuienEntrego();
                        $arr_bien['fecha_devolucion'] = $value->getFechaEstimadaDevolucion()->format("d-m-Y");
                        if ($value->getApenomReceptorFirmante())
                            $arr_bien['quienrecibio'] = $value->getApenomReceptorFirmante();
                    }
                    break;
                case 5:

                    $biDaniado = $this->entityManager->getRepository(BiDaniado::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));
                    
                    foreach ($biDaniado as $value) {
                        $arr_bien['observacion'] = $value->getObservacion();
                        //  $arr_bien['quienentrego'] = $value->getApenomQuienEntrego();
                        $arr_bien['fechaRetiro'] = $value->getFechaRetiro()->format("d-m-Y");
                        $arr_bien['daniodetectado'] = $value->getDanioDetectado();
                    }
                    break;
                case 6:
                    /*
                      //busco datos del bi dañado
                      $biDaniado = $this->entityManager->getRepository(BiDaniado::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));
                      foreach ($biDaniado as $value) {
                      $arr_bien['observacion'] = $value->getObservacion();
                      //  $arr_bien['quienentrego'] = $value->getApenomQuienEntrego();
                      $arr_bien['fechaRetiro'] = $value->getFechaRetiro()->format("d-m-Y");
                      $arr_bien['daniodetectado'] = $value->getDanioDetectado();


                      } */
                    $envioReparacion = $this->entityManager->getRepository(EnvioReparacion::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));

                    foreach ($envioReparacion as $value) {
                        $arr_bien['observacion'] = $value->getObservacion();
                        //  $arr_bien['quienentrego'] = $value->getApenomQuienEntrego();
                        // $arr_bien['fechaEnvio'] = $value->getFechaEnvio()->format("d-m-Y");
                        $arr_bien['daniodetectado'] = $value->getBiDaniadoIdBiDaniado()->getDanioDetectado();
                        $arr_bien['reparador'] = $value->getReparadorIdReparador()->getReparador();
                    }

                    break;
                case 7:

                    break;
            }
        }
        return $arr_bien;
    }

}
