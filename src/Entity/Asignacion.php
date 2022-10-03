<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * Asignacion
 *
 * @ORM\Table(name="asignacion", indexes={@ORM\Index(name="fk_asignacion_movimiento1_idx", columns={"movimiento_id_movimiento"})})
 * @ORM\Entity
 */
class Asignacion
{
    /**
     * @var int
     *
     * @ORM\Column(name="idasignacion", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idasignacion;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_asignacion", type="date", nullable=true)
     */
    private $fechaAsignacion;

    /**
     * @var string
     *
     * @ORM\Column(name="apenom_quien_entrego", type="string", length=45, nullable=false)
     */
    private $apenomQuienEntrego;

    /**
     * @var string|null
     *
     * @ORM\Column(name="apenom_receptor_firmante", type="string", length=45, nullable=true)
     */
    private $apenomReceptorFirmante;

    /**
     * @var string|null
     *
     * @ORM\Column(name="observacion", type="string", length=45, nullable=true)
     */
    private $observacion;

    /**
     * @var \Movimiento
     *
     * @ORM\ManyToOne(targetEntity="Movimiento")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="movimiento_id_movimiento", referencedColumnName="id_movimiento")
     * })
     */
    private $movimientoIdMovimiento;

    public function getIdasignacion(): ?int
    {
        return $this->idasignacion;
    }

    public function getFechaAsignacion(): ?\DateTimeInterface
    {
        return $this->fechaAsignacion;
    }

    public function setFechaAsignacion(?\DateTimeInterface $fechaAsignacion): self
    {
        $this->fechaAsignacion = $fechaAsignacion;

        return $this;
    }

    public function getApenomQuienEntrego(): ?string
    {
        return $this->apenomQuienEntrego;
    }

    public function setApenomQuienEntrego(string $apenomQuienEntrego): self
    {
        $this->apenomQuienEntrego = $apenomQuienEntrego;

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

    public function getObservacion(): ?string
    {
        return $this->observacion;
    }

    public function setObservacion(?string $observacion): self
    {
        $this->observacion = $observacion;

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


}
