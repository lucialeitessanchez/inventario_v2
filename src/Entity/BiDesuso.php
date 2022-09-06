<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * BiDesuso
 *
 * @ORM\Table(name="bi_desuso", indexes={@ORM\Index(name="fk_bi_desuso_movimiento1_idx", columns={"movimiento_id_movimiento"})})
 * @ORM\Entity
 */
class BiDesuso
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_bi_desuso", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idBiDesuso;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_desuso", type="date", nullable=false)
     */
    private $fechaDesuso;

    /**
     * @var string
     *
     * @ORM\Column(name="diagnostico", type="string", length=255, nullable=false, options={"comment"="descripcion del diagnostico y el motivo de que se declare en desuso"})
     */
    private $diagnostico;

    /**
     * @var string
     *
     * @ORM\Column(name="apenom_responsable_diagnostico", type="string", length=255, nullable=false)
     */
    private $apenomResponsableDiagnostico;

    /**
     * @var string|null
     *
     * @ORM\Column(name="observacion", type="string", length=255, nullable=true)
     */
    private $observacion;

    /**
     * @var string|null
     *
     * @ORM\Column(name="apenom_receptor_firmante", type="string", length=100, nullable=true)
     */
    private $apenomReceptorFirmante;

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

    public function getIdBiDesuso(): ?int
    {
        return $this->idBiDesuso;
    }

    public function getFechaDesuso(): ?\DateTimeInterface
    {
        return $this->fechaDesuso;
    }

    public function setFechaDesuso(\DateTimeInterface $fechaDesuso): self
    {
        $this->fechaDesuso = $fechaDesuso;

        return $this;
    }

    public function getDiagnostico(): ?string
    {
        return $this->diagnostico;
    }

    public function setDiagnostico(string $diagnostico): self
    {
        $this->diagnostico = $diagnostico;

        return $this;
    }

    public function getApenomResponsableDiagnostico(): ?string
    {
        return $this->apenomResponsableDiagnostico;
    }

    public function setApenomResponsableDiagnostico(string $apenomResponsableDiagnostico): self
    {
        $this->apenomResponsableDiagnostico = $apenomResponsableDiagnostico;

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


}
