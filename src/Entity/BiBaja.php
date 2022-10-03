<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * BiBaja
 *
 * @ORM\Table(name="bi_baja", indexes={@ORM\Index(name="fk_bi_baja_movimiento1_idx", columns={"movimiento_id_movimiento"})})
 * @ORM\Entity
 */
class BiBaja
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_bi_baja", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idBiBaja;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_baja", type="date", nullable=false)
     */
    private $fechaBaja;

    /**
     * @var string|null
     *
     * @ORM\Column(name="motivo", type="string", length=255, nullable=true)
     */
    private $motivo;

    /**
     * @var string|null
     *
     * @ORM\Column(name="responsable_indica_baja", type="string", length=45, nullable=true)
     */
    private $responsableIndicaBaja;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_form_stg", type="date", nullable=true)
     */
    private $fechaFormStg;

    /**
     * @var string|null
     *
     * @ORM\Column(name="observacion", type="string", length=255, nullable=true)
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

    public function getIdBiBaja(): ?int
    {
        return $this->idBiBaja;
    }

    public function getFechaBaja(): ?\DateTimeInterface
    {
        return $this->fechaBaja;
    }

    public function setFechaBaja(\DateTimeInterface $fechaBaja): self
    {
        $this->fechaBaja = $fechaBaja;

        return $this;
    }

    public function getMotivo(): ?string
    {
        return $this->motivo;
    }

    public function setMotivo(?string $motivo): self
    {
        $this->motivo = $motivo;

        return $this;
    }

    public function getResponsableIndicaBaja(): ?string
    {
        return $this->responsableIndicaBaja;
    }

    public function setResponsableIndicaBaja(?string $responsableIndicaBaja): self
    {
        $this->responsableIndicaBaja = $responsableIndicaBaja;

        return $this;
    }

    public function getFechaFormStg(): ?\DateTimeInterface
    {
        return $this->fechaFormStg;
    }

    public function setFechaFormStg(?\DateTimeInterface $fechaFormStg): self
    {
        $this->fechaFormStg = $fechaFormStg;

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
