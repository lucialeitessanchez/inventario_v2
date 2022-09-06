<?php

namespace App\Entity;

use Doctrine\ORM\Mapping as ORM;

/**
 * BiActivo
 *
 * @ORM\Table(name="bi_activo", indexes={@ORM\Index(name="fk_bi_activo_movimiento1_idx", columns={"movimiento_id_movimiento"}), @ORM\Index(name="fk_bi_activo_bi_inactivo1_idx", columns={"bi_inactivo_id_bi_inactivo"})})
 * @ORM\Entity
 */
class BiActivo
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_bi_activo", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idBiActivo;

    /**
     * @var string
     *
     * @ORM\Column(name="motivo", type="string", length=255, nullable=false)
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
     * @var \BiInactivo
     *
     * @ORM\ManyToOne(targetEntity="BiInactivo")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="bi_inactivo_id_bi_inactivo", referencedColumnName="id_bi_inactivo")
     * })
     */
    private $biInactivoIdBiInactivo;

    /**
     * @var \Movimiento
     *
     * @ORM\ManyToOne(targetEntity="Movimiento")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="movimiento_id_movimiento", referencedColumnName="id_movimiento")
     * })
     */
    private $movimientoIdMovimiento;

    public function getIdBiActivo(): ?int
    {
        return $this->idBiActivo;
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

    public function getBiInactivoIdBiInactivo(): ?BiInactivo
    {
        return $this->biInactivoIdBiInactivo;
    }

    public function setBiInactivoIdBiInactivo(?BiInactivo $biInactivoIdBiInactivo): self
    {
        $this->biInactivoIdBiInactivo = $biInactivoIdBiInactivo;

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
