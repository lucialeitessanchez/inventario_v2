<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * Prestamo
 *
 * @ORM\Table(name="prestamo", indexes={@ORM\Index(name="fk_prestamo_movimiento1_idx", columns={"movimiento_id_movimiento"})})
 * @ORM\Entity
 */
class Prestamo {

    public function __toString() {
        return strval($this->getIdPrestamo());
        
    }

   

    /**
     * @var int
     *
     * @ORM\Column(name="id_prestamo", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idPrestamo;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_prestamo", type="date", nullable=false)
     */
    private $fechaPrestamo;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_estimada_devolucion", type="date", nullable=false)
     */
    private $fechaEstimadaDevolucion;

    /**
     * @var string|null
     *
     * @ORM\Column(name="condicion_bi_prestado", type="string", length=255, nullable=true)
     */
    private $condicionBiPrestado;

    /**
     * @var string
     *
     * @ORM\Column(name="apenom_quien_entrego", type="string", length=255, nullable=false)
     */
    private $apenomQuienEntrego;

    /**
     * @var string|null
     *
     * @ORM\Column(name="apenom_receptor_firmante", type="string", length=255, nullable=true)
     */
    private $apenomReceptorFirmante;

    /**
     * @var string|null
     *
     * @ORM\Column(name="observacion", type="string", length=255, nullable=true)
     */
    private $observacion;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_baja", type="datetime", nullable=true, options={"comment"="solo para error de carga"})
     */
    private $fechaBaja;

    /**
     * @var \Movimiento
     *
     * @ORM\ManyToOne(targetEntity="Movimiento")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="movimiento_id_movimiento", referencedColumnName="id_movimiento")
     * })
     */
    private $movimientoIdMovimiento;

    public function getIdPrestamo(): ?int {
        return $this->idPrestamo;
    }

    public function getFechaPrestamo(): ?\DateTimeInterface {
        return $this->fechaPrestamo;
    }

    public function setFechaPrestamo(\DateTimeInterface $fechaPrestamo): self {
        $this->fechaPrestamo = $fechaPrestamo;

        return $this;
    }

    public function getFechaEstimadaDevolucion(): ?\DateTimeInterface {
        return $this->fechaEstimadaDevolucion;
    }

    public function setFechaEstimadaDevolucion(\DateTimeInterface $fechaEstimadaDevolucion): self {
        $this->fechaEstimadaDevolucion = $fechaEstimadaDevolucion;

        return $this;
    }

    public function getCondicionBiPrestado(): ?string {
        return $this->condicionBiPrestado;
    }

    public function setCondicionBiPrestado(?string $condicionBiPrestado): self {
        $this->condicionBiPrestado = $condicionBiPrestado;

        return $this;
    }

    public function getApenomQuienEntrego(): ?string {
        return $this->apenomQuienEntrego;
    }

    public function setApenomQuienEntrego(string $apenomQuienEntrego): self {
        $this->apenomQuienEntrego = $apenomQuienEntrego;

        return $this;
    }

    public function getApenomReceptorFirmante(): ?string {
        return $this->apenomReceptorFirmante;
    }

    public function setApenomReceptorFirmante(?string $apenomReceptorFirmante): self {
        $this->apenomReceptorFirmante = $apenomReceptorFirmante;

        return $this;
    }

    public function getObservacion(): ?string {
        return $this->observacion;
    }

    public function setObservacion(?string $observacion): self {
        $this->observacion = $observacion;

        return $this;
    }

    public function getFechaBaja(): ?\DateTimeInterface {
        return $this->fechaBaja;
    }

    public function setFechaBaja(?\DateTimeInterface $fechaBaja): self {
        $this->fechaBaja = $fechaBaja;

        return $this;
    }

    public function getMovimientoIdMovimiento(): ?Movimiento {
        return $this->movimientoIdMovimiento;
    }

    public function setMovimientoIdMovimiento(?Movimiento $movimientoIdMovimiento): self {
        $this->movimientoIdMovimiento = $movimientoIdMovimiento;

        return $this;
    }

}
