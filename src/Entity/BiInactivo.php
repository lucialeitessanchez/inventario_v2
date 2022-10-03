<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * BiInactivo
 *
 * @ORM\Table(name="bi_inactivo", indexes={@ORM\Index(name="fk_bi_inactivo_movimiento1_idx", columns={"movimiento_id_movimiento"})})
 * @ORM\Entity
 */
class BiInactivo
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_bi_inactivo", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idBiInactivo;

    /**
     * @var string
     *
     * @ORM\Column(name="motivo", type="string", length=255, nullable=false)
     */
    private $motivo;

    /**
     * @var string
     *
     * @ORM\Column(name="responsable_indica_cambio", type="string", length=255, nullable=false)
     */
    private $responsableIndicaCambio;

    /**
     * @var string|null
     *
     * @ORM\Column(name="responsable_superior_firmante", type="string", length=255, nullable=true)
     */
    private $responsableSuperiorFirmante;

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

    public function getIdBiInactivo(): ?int
    {
        return $this->idBiInactivo;
    }

    public function getMotivo(): ?string
    {
        return $this->motivo;
    }

    public function setMotivo(string $motivo): self
    {
        $this->motivo = $motivo;

        return $this;
    }

    public function getResponsableIndicaCambio(): ?string
    {
        return $this->responsableIndicaCambio;
    }

    public function setResponsableIndicaCambio(string $responsableIndicaCambio): self
    {
        $this->responsableIndicaCambio = $responsableIndicaCambio;

        return $this;
    }

    public function getResponsableSuperiorFirmante(): ?string
    {
        return $this->responsableSuperiorFirmante;
    }

    public function setResponsableSuperiorFirmante(?string $responsableSuperiorFirmante): self
    {
        $this->responsableSuperiorFirmante = $responsableSuperiorFirmante;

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
