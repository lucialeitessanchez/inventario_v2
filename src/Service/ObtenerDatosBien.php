<?php

namespace App\Service;

use Doctrine\ORM\EntityManagerInterface;
use App\Entity\Bien;
use App\Entity\Movimiento;
use App\Entity\Asignacion;
use App\Entity\Prestamo;
use App\Entity\Devolucion;
use App\Entity\BiDaniado;
use App\Entity\EnvioReparacion;
use App\Entity\DevolucionReparador;
use App\Entity\RetornoBiReparado;
use App\Entity\BiBaja;
use App\Entity\CeseMovimiento;
use App\Entity\CabeceraFactura;
//use App\Entity\TipoMovimiento;
use App\Entity\Rama;
use App\Entity\Oficina;
use App\Entity\TipoAdquisicion;
use App\Entity\Ubicacion;
use App\Entity\Responsable;
use App\Entity\Usuario;
use Symfony\Component\HttpFoundation\JsonResponse;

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

    public function getDatosBien($idBien, $idMovimiento) {

        $bien = $this->entityManager->getRepository(Bien::class)->find($idBien);

        $arr_bien = array();
        if ($bien->getUltimoIdMovimiento()) {

            //datos del ultimo movimiento, responsable, oficina, ubicacion,fecha)
            if ($idMovimiento == 0) {
                $movimiento = $this->entityManager->getRepository(Movimiento::class)->find($bien->getUltimoIdMovimiento());
            } else {
                //datos del movimiento, responsable, oficina, ubicacion,fecha)
                $movimiento = $this->entityManager->getRepository(Movimiento::class)->find($idMovimiento);
            }
//responsables
            $respoPlanta = $movimiento->getResponsableIdResponsablePlanta();
            $respoFunc = $movimiento->getResponsableIdResponsableFunc();
            $tipo_movimiento = $movimiento->getTipoMovimientoIdtipoMovimiento();
//oficina - ubicacion
            $oficina = $this->entityManager->getRepository(Oficina::class)->find($movimiento->getOficinaIdOficina());
            $ubicacion = $this->entityManager->getRepository(Ubicacion::class)->find($oficina->getUbicacionIdUbicacion());
            $ubicacion_text = $ubicacion->getCalle() . " " . $ubicacion->getNro();
            $arr_bien['nrofactura'] = "";
            $arr_bien['importeFactura'] = "";
//factura FALTA corroborar si es organismo publico no va a tener factura
            if ($bien->getCabeceraFacturaIdCabeceraFactura()) {
                $factura = $this->entityManager->getRepository(CabeceraFactura::class)->find($bien->getCabeceraFacturaIdCabeceraFactura());
                $arr_bien['nrofactura'] = $factura->getNroFactura();
                $arr_bien['importeFactura'] = $factura->getImporteTotal();
            }
//proveedor
//$proveedor = $factura->getProveedorIdProveedor();
            $proveedor = $bien->getProveedorIdProveedor(); //porque siempre tiene proveedor o abastecedor
            If ($proveedor) {
                $arr_bien['proveedor'] = $proveedor->getNombre();
            } else {
                $arr_bien['proveedor'] = "Sin dato";
            }
            $tipoAdquisicion = $this->entityManager->getRepository(TipoAdquisicion::class)->find($bien->getTipoAdquisicionIdtipoAdquisicion()->getIdtipoAdquisicion());
            $arr_bien['tipoAdquisicion'] = $tipoAdquisicion->getIdtipoAdquisicion();
            $arr_bien['tipoAdquisicion_text'] = $tipoAdquisicion->getTipoAdquisicion();
            $arr_bien['datos_compra1'] = "";
            $arr_bien['datos_compra2'] = "";
            $arr_bien['datos_compra3'] = "";
            $arr_bien['datos_compra4'] = "";
            switch ($arr_bien['tipoAdquisicion']) {

                case 1:
                    $arr_bien['datos_compra1'] = "Nro Licitación: " . $bien->getNroLicitacion();
                    if ($bien->getFechaLicitacion())
                        $arr_bien['datos_compra2'] = "Fecha Licitación: " . $bien->getFechaLicitacion()->format("d-m-Y");
                    if ($bien->getExpteLicitacion())
                        $arr_bien['datos_compra3'] = "Expte.Licitación: " . $bien->getExpteLicitacion();
                    $arr_bien['datos_compra4'] = "Resolución: " . $bien->getNroResolucionComLicitacion();
                    break;

                case 2:
                    $arr_bien['datos_compra1'] = "Nro. Gestión: " . $bien->getNroGestionDirecta();
                    if ($bien->getFechaGestionDirecta())
                        $arr_bien['datos_compra2'] = "Fecha Gestión: " . $bien->getFechaGestionDirecta()->format("d-m-Y");
                    $arr_bien['datos_compra3'] = "Expte.Gestión: " . $bien->getExpteGestionDirecta();
                    $arr_bien['datos_compra4'] = "Resolución: " . $bien->getNroResolucionCompDirecta();
                    break;
                case 3:
                    $arr_bien['datos_compra1'] = "";
                    $arr_bien['datos_compra2'] = "";
                    $arr_bien['datos_compra3'] = "";
                    $arr_bien['datos_compra4'] = "";
                    break;
            }

            $arr_bien['idBien'] = $bien->getIdBien();
            $arr_bien['nro_comp'] = $idMovimiento;
            $arr_bien['fecha_ultimo_mov'] = $movimiento->getFechaMovimiento()->format("d-m-Y");
            $arr_bien['tipo_ultimo_mov'] = $movimiento->getTipoMovimientoIdtipoMovimiento()->getIdTipoMovimiento();
            $arr_bien['tipo_ultimo_mov_text'] = $movimiento->getTipoMovimientoIdtipoMovimiento()->getMovimiento();
            $arr_bien['oficina'] = $oficina->getNombreOficina();
            $arr_bien['ubicacion'] = $oficina->getUbicacionIdUbicacion()->getCalle() . " " . $oficina->getUbicacionIdUbicacion()->getNro();
            $arr_bien['responsableplanta'] = "";
            $arr_bien['responsablefunc'] = "";
            $arr_bien['area'] = "";
            $arr_bien['observacion'] = "";
            if ($respoPlanta)
                $arr_bien['responsableplanta'] = $respoPlanta->getNombre();
                $arr_bien['area'] = $respoPlanta->getAreaIdArea()->getArea();
            if ($respoFunc) {
                $arr_bien['responsablefunc'] = $respoFunc->getNombre();
               
            }
            $rama = $this->entityManager->getRepository(Rama::class)->find($bien->getRamaIdRama());
            $arr_bien['codigo'] = $rama->getTipoIdTipo()->getIdTipo() . "-" . $rama->getIdRama() . "-" . $bien->getIdBien();

            //descripcion del bien
            $tipo = $rama->getTipoIdTipo();
            $tipoDesc = $rama->getTipoIdTipo()->getNombreTipo();
            $ramaDesc = $rama->getRama();

            $arr_bien['tipo'] = $tipoDesc;
            $arr_bien['descripcion'] = $tipoDesc . " " . $ramaDesc;
            $arr_bien['marca'] = $bien->getMarca();
            $arr_bien['modelo'] = $bien->getModelo();
            $arr_bien['nroserie'] = $bien->getNroSerie();
            $arr_bien['nroimei'] = $bien->getNroImei();
            $arr_bien['nrosari'] = $bien->getNroSari();
            $arr_bien['detalle'] = $bien->getDescripcionObservacion();
            $arr_bien['observacionMov'] = $bien->getObservacion();

            switch ($movimiento->getTipoMovimientoIdtipoMovimiento()->getIdTipoMovimiento()) {

                case 2:

                    $asignacion = $this->entityManager->getRepository(Asignacion::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));
                    //usuarios asignados
                    $usuarios = $this->entityManager->getRepository(Usuario::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));
                    foreach ($asignacion as $value) {
                        $arr_bien['observacion'] = $value->getObservacion();
                        $arr_bien['quien_entrego'] = $value->getApenomQuienEntrego();
                        $arr_bien['quien_recibe'] = $value->getApenomReceptorFirmante();
                    }
                    $i = 0;
                   if ($usuarios) {
                        foreach ($usuarios as $value) {
                            $arr_bien['usuarios'][$i] = $value->getApenomUsuario();
                            $i++;
                        }
                    }

                    break;
                case 3:
                    $prestamo = $this->entityManager->getRepository(Prestamo::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));
                    foreach ($prestamo as $value) {
                        $arr_bien['observacion'] = $value->getObservacion();
                        $arr_bien['condicionBiPrestado'] = $value->getCondicionBiPrestado();
                        $arr_bien['fechaEstimadaDevolucion'] = $value->getFechaEstimadaDevolucion()->format("d-m-Y");
                        $arr_bien['quien_entrego'] = $value->getApenomQuienEntrego();
                        $arr_bien['quien_recibe'] = $value->getApenomReceptorFirmante();
                    }
                    break;
                case 4:
                    $devolucion = $this->entityManager->getRepository(Devolucion::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));
                    foreach ($devolucion as $value) {
                        $arr_bien['comp_prestamo'] = $value->getPrestamoIdPrestamo()->getMovimientoIdMovimiento()->getIdMovimiento();
                        $arr_bien['observacion'] = $value->getObservacion();
                        $arr_bien['condicionBiDevuelto'] = $value->getCondicionBiDevuelto();
                        $arr_bien['fechaDevolucion'] = $value->getFechaDevolucion()->format("d-m-Y");
                        $arr_bien['quienDevuelve'] = $value->getApenomQuienDevuelve();
                        $arr_bien['quienRecibe'] = $value->getApenomReceptorFirmante();
                    }
                    break;
                case 5:
                    $bidaniado = $this->entityManager->getRepository(BiDaniado::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));
                    foreach ($bidaniado as $value) {
                        $arr_bien['comp_bidaniado'] = $value->getMovimientoIdMovimiento()->getIdMovimiento();
                        $arr_bien['observacion'] = $value->getObservacion();
                        $arr_bien['daniodetectado'] = $value->getDanioDetectado();
                        $arr_bien['fechaRetiro'] = $value->getFechaRetiro()->format("d-m-Y");
                        $arr_bien['quienentrega'] = $value->getApenomResponsableEntrega();
                        $arr_bien['quienretira'] = $value->getApenomResponsableRetiro();
                    }
                    break;
                case 6:
                    $envioReparacion = $this->entityManager->getRepository(EnvioReparacion::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));
                    foreach ($envioReparacion as $value) {
                        $arr_bien['comp_envio'] = $value->getMovimientoIdMovimiento()->getIdMovimiento();
                        $arr_bien['comp_bidaniado'] = $value->getBiDaniadoIdBiDaniado()->getMovimientoIdMovimiento()->getIdMovimiento();
                        $arr_bien['tiporeparacion'] = $value->getTipoReparacion();
                        $arr_bien['reparador'] = $value->getReparadorIdReparador()->getReparador();
                        $arr_bien['daniodetectado'] = $value->getBiDaniadoIdBiDaniado()->getDanioDetectado();
                        $arr_bien['observacion'] = $value->getObservacion();
                        $arr_bien['fechaEnvio'] = $value->getFechaEnvio()->format("d-m-Y");
                        $arr_bien['fechaEstimadaDevolucion'] = $value->getFechaEstimadaDevolucion()->format("d-m-Y");
                        $arr_bien['contactoreparador'] = $value->getContactoReparador();
                        $arr_bien['telefono'] = $value->getTelefono();
                    }
                    break;
                case 7:
                    $devolucionReparador = $this->entityManager->getRepository(DevolucionReparador::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));
                    foreach ($devolucionReparador as $value) {
                        $arr_bien['comp_devolucion'] = $value->getMovimientoIdMovimiento()->getIdMovimiento();
                        //$arr_bien['comp_bidaniado'] = $value->getBiDaniadoIdBiDaniado()->getMovimientoIdMovimiento()->getIdMovimiento();
                        //  $arr_bien['tiporeparacion'] = $value->getTipoReparacion();
                        //$arr_bien['reparador'] = $value->getReparadorIdReparador()->getReparador();
                        $arr_bien['reparador'] = $value->getEnvioReparacionIdEnvioReparacion()->getReparadorIdReparador()->getReparador();
                        $arr_bien['comp_envio'] = $value->getEnvioReparacionIdEnvioReparacion()->getMovimientoIdMovimiento()->getIdMovimiento();
//   $arr_bien['daniodetectado'] = $value->getBiDaniadoIdBiDaniado()->getDanioDetectado();
                        $arr_bien['observacion'] = $value->getObservacion();
                        $arr_bien['condicion'] = $value->getCondicion();
                        $arr_bien['fechaDevolucion'] = $value->getFechaDevolucion()->format("d-m-Y");
                        $arr_bien['quien_recibe'] = $value->getApenomReceptor();
                        //$arr_bien['contactoreparador'] = $value->getContactoReparador();
                        //$arr_bien['telefono'] = $value->getTelefono();                        
                    }
                    break;
                case 8:
                    $retornoBi = $this->entityManager->getRepository(RetornoBiReparado::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));
                    foreach ($retornoBi as $value) {
                        $arr_bien['comp_retorno'] = $value->getMovimientoIdMovimiento()->getIdMovimiento();
                        //$arr_bien['comp_bidaniado'] = $value->getBiDaniadoIdBiDaniado()->getMovimientoIdMovimiento()->getIdMovimiento();
                        //  $arr_bien['tiporeparacion'] = $value->getTipoReparacion();
                        //$arr_bien['reparador'] = $value->getReparadorIdReparador()->getReparador();
                        // $arr_bien['reparador'] = $value->getEnvioReparacionIdEnvioReparacion()->getReparadorIdReparador()->getReparador();
                        $arr_bien['comp_biDaniado'] = $value->getBiDaniadoIdBiDaniado()->getMovimientoIdMovimiento()->getIdMovimiento();
//   $arr_bien['daniodetectado'] = $value->getBiDaniadoIdBiDaniado()->getDanioDetectado();
                        $arr_bien['observacion'] = $value->getObservacion();
//                        $arr_bien['condicion'] = $value->getCondicion();
                        $arr_bien['fechaRetorno'] = $value->getFechaRetorno()->format("d-m-Y");
                        //$arr_bien['contactoreparador'] = $value->getContactoReparador();
                        //$arr_bien['telefono'] = $value->getTelefono();   
                        $arr_bien['quien_entrego'] = $value->getApenomResponsableEntrega();
                        $arr_bien['quien_recibe'] = $value->getApenomReceptorFirmante();
                    }
                    break;

                case 12:
                    $bajaBi = $this->entityManager->getRepository(BiBaja::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));
                    foreach ($bajaBi as $value) {
                        $arr_bien['motivo'] = $value->getMotivo();
                        $responsable = $this->entityManager->getRepository(Responsable::class)->find($value->getResponsableIndicaBaja());
                        $arr_bien['responsable_indica_baja'] = $responsable->getNombre();
                        $arr_bien['observaciones_baja'] = $value->getObservacion();
                    }
                case 13:
                    $ceseMov = $this->entityManager->getRepository(CeseMovimiento::class)->findBy(array('movimientoIdMovimiento' => $idMovimiento));
                    foreach ($ceseMov as $value) {
                        $arr_bien['motivo'] = $value->getObservacion();
                        // $responsable = $this->entityManager->getRepository(Responsable::class)->find($value->getResponsableIndicaBaja());
                        // $arr_bien['responsable_indica_baja'] = $responsable->getNombre();
                        // $arr_bien['observaciones_baja'] = $value->getObservacion();
                    }
            }
        }
        
        return $arr_bien;
        
       
    }

}
