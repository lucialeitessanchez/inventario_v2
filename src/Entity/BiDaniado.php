<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * BiDaniado
 *
 * @ORM\Table(name="bi_daniado", indexes={@ORM\Index(name="fk_bi_daniado_movimiento1_idx", columns={"movimiento_id_movimiento"})})
 * @ORM\Entity
 */
class BiDaniado
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_bi_daniado", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idBiDaniado;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_retiro", type="date", nullable=false)
     */
    private $fechaRetiro;

    /**
     * @var string|null
     *
     * @ORM\Column(name="apenom_responsable_retiro", type="string", length=255, nullable=true)
     */
    private $apenomResponsableRetiro;

    /**
     * @var string|null
     *
     * @ORM\Column(name="apenom_responsable_entrega", type="string", length=255, nullable=true)
     */
    private $apenomResponsableEntrega;

    /**
     * @var string
     *
     * @ORM\Column(name="danio_detectado", type="string", length=255, nullable=false)
     */
    private $danioDetectado;

    /**
     * @var string|null
     *
     * @ORM\Column(name="observacion", type="string", length=255, nullable=true)
     */
    private $observacion;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_baja", type="datetime", nullable=true, options={"comment"="solo por error de carga"})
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

    public function getIdBiDaniado(): ?int
    {
        return $this->idBiDaniado;
    }

    public function getFechaRetiro(): ?\DateTimeInterface
    {
        return $this->fechaRetiro;
    }

    public function setFechaRetiro(\DateTimeInterface $fechaRetiro): self
    {
        $this->fechaRetiro = $fechaRetiro;

        return $this;
    }

    public function getApenomResponsableRetiro(): ?string
    {
        return $this->apenomResponsableRetiro;
    }

    public function setApenomResponsableRetiro(?string $apenomResponsableRetiro): self
    {
        $this->apenomResponsableRetiro = $apenomResponsableRetiro;

        return $this;
    }

    public function getApenomResponsableEntrega(): ?string
    {
        return $this->apenomResponsableEntrega;
    }

    public function setApenomResponsableEntrega(?string $apenomResponsableEntrega): self
    {
        $this->apenomResponsableEntrega = $apenomResponsableEntrega;

        return $this;
    }

    public function getDanioDetectado(): ?string
    {
        return $this->danioDetectado;
    }

    public function setDanioDetectado(string $danioDetectado): self
    {
        $this->danioDetectado = $danioDetectado;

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


}
