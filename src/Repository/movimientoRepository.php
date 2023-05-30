<?php

namespace App\Repository;

use Doctrine\Bundle\DoctrineBundle\Repository\ServiceEntityRepository;
use Doctrine\Persistence\ManagerRegistry;
//use Doctrine\ORM\NonUniqueResultException;
use App\Entity\Movimiento;
use App\Entity\Ubicacion;

class movimientoRepository extends ServiceEntityRepository {

    public function __construct(ManagerRegistry $registry) {
        parent::__construct($registry, Movimiento::class);
    }

    //-------------------------------------------------------------------------
    public function findAll_ubi() {

         $dql = ' SELECT m,u ';
          $dql .= ' FROM ' . Movimiento::class . ' m ';
          $dql .= ' JOIN '. Ubicacion::class.' u ';
        //  $dql .= ' where m.ubicacionIdUbicacion=u.idUbicacion ';
          //. '(select d.institucionIdInstitucion '
          //. ' from ' . Destinatario::class . ' d )';
         
       $consulta = $this->getEntityManager()->createQuery($dql);
       // return $this->findBy(array(), array('idInstitucion' => 'DESC'));
        return $consulta->getResult();
    }

    //-------------------------------------------------------------------------
}
