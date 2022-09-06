<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * BiInactivo
 *
 * @ORM\Table(name="bi_inactivo")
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
     * @ORM\Column(name="motivo", type="string", length=45, nullable=false)
     */
    private $motivo;

    /**
     * @var string
     *
     * @ORM\Column(name="responsable_indica_cambio", type="string", length=45, nullable=false)
     */
    private $responsableIndicaCambio;

    /**
     * @var string|null
     *
     * @ORM\Column(name="responsable_superior_firmante", type="string", length=45, nullable=true)
     */
    private $responsableSuperiorFirmante;

    /**
     * @var string|null
     *
     * @ORM\Column(name="observacion", type="string", length=255, nullable=true)
     */
    private $observacion;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="movimiento_id_movimiento", type="datetime", nullable=false)
     */
    private $movimientoIdMovimiento;

    /**
     * @var string|null
     *
     * @ORM\Column(name="fecha_baja", type="string", length=45, nullable=true, options={"comment"="solo por error de carga"})
     */
    private $fechaBaja;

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

    public function getMovimientoIdMovimiento(): ?\DateTimeInterface
    {
        return $this->movimientoIdMovimiento;
    }

    public function setMovimientoIdMovimiento(\DateTimeInterface $movimientoIdMovimiento): self
    {
        $this->movimientoIdMovimiento = $movimientoIdMovimiento;

        return $this;
    }

    public function getFechaBaja(): ?string
    {
        return $this->fechaBaja;
    }

    public function setFechaBaja(?string $fechaBaja): self
    {
        $this->fechaBaja = $fechaBaja;

        return $this;
    }


}
