<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * Devolucion
 *
 * @ORM\Table(name="devolucion", indexes={@ORM\Index(name="fk_devolucion_prestamo1_idx", columns={"prestamo_id_prestamo"}), @ORM\Index(name="fk_devolucion_movimiento1_idx", columns={"movimiento_id_movimiento"})})
 * @ORM\Entity
 */
class Devolucion
{
    /**
     * @var int
     *
     * @ORM\Column(name="iddevolucion", type="integer", nullable=false, options={"comment"="nro comprobante de devolucion"})
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $iddevolucion;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_devolucion", type="date", nullable=false)
     */
    private $fechaDevolucion;

    /**
     * @var string|null
     *
     * @ORM\Column(name="condicion_bi_devuelto", type="string", length=255, nullable=true)
     */
    private $condicionBiDevuelto;

    /**
     * @var string|null
     *
     * @ORM\Column(name="observacion", type="string", length=255, nullable=true)
     */
    private $observacion;

    /**
     * @var string|null
     *
     * @ORM\Column(name="apenom_quien_devuelve", type="string", length=255, nullable=true)
     */
    private $apenomQuienDevuelve;

    /**
     * @var string|null
     *
     * @ORM\Column(name="apenom_receptor_firmante", type="string", length=255, nullable=true)
     */
    private $apenomReceptorFirmante;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_baja", type="date", nullable=true, options={"comment"="solo por error de carga"})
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

    /**
     * @var \Prestamo
     *
     * @ORM\ManyToOne(targetEntity="Prestamo")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="prestamo_id_prestamo", referencedColumnName="id_prestamo")
     * })
     */
    private $prestamoIdPrestamo;

    public function getIddevolucion(): ?int
    {
        return $this->iddevolucion;
    }

    public function getFechaDevolucion(): ?\DateTimeInterface
    {
        return $this->fechaDevolucion;
    }

    public function setFechaDevolucion(\DateTimeInterface $fechaDevolucion): self
    {
        $this->fechaDevolucion = $fechaDevolucion;

        return $this;
    }

    public function getCondicionBiDevuelto(): ?string
    {
        return $this->condicionBiDevuelto;
    }

    public function setCondicionBiDevuelto(?string $condicionBiDevuelto): self
    {
        $this->condicionBiDevuelto = $condicionBiDevuelto;

        return $this;
    }

    public function getObservacion(): ?string
    {
        return $this->observacion;
    }

    public function setObservacion(?string $observacion): self
    {
        $this->observacion = $observacion;

        return $this;
    }

    public function getApenomQuienDevuelve(): ?string
    {
        return $this->apenomQuienDevuelve;
    }

    public function setApenomQuienDevuelve(?string $apenomQuienDevuelve): self
    {
        $this->apenomQuienDevuelve = $apenomQuienDevuelve;

        return $this;
    }

    public function getApenomReceptorFirmante(): ?string
    {
        return $this->apenomReceptorFirmante;
    }

    public function setApenomReceptorFirmante(?string $apenomReceptorFirmante): self
    {
        $this->apenomReceptorFirmante = $apenomReceptorFirmante;

        return $this;
    }

    public function getFechaBaja(): ?\DateTimeInterface
    {
        return $this->fechaBaja;
    }

    public function setFechaBaja(?\DateTimeInterface $fechaBaja): self
    {
        $this->fechaBaja = $fechaBaja;

        return $this;
    }

    public function getMovimientoIdMovimiento(): ?Movimiento
    {
        return $this->movimientoIdMovimiento;
    }

    public function setMovimientoIdMovimiento(?Movimiento $movimientoIdMovimiento): self
    {
        $this->movimientoIdMovimiento = $movimientoIdMovimiento;

        return $this;
    }

    public function getPrestamoIdPrestamo(): ?Prestamo
    {
        return $this->prestamoIdPrestamo;
    }

    public function setPrestamoIdPrestamo(?Prestamo $prestamoIdPrestamo): self
    {
        $this->prestamoIdPrestamo = $prestamoIdPrestamo;

        return $this;
    }

public function __toString() {
        return strval($this->getMovimientoIdMovimiento()); }
}
