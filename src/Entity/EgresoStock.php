<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * EgresoStock
 *
 * @ORM\Table(name="egreso_stock", indexes={@ORM\Index(name="fk_egreso_stock_rama1_idx", columns={"rama_id_rama"}), @ORM\Index(name="fk_egreso_stock_responsable1_idx", columns={"responsable_id_responsable"})})
 * @ORM\Entity
 */
class EgresoStock {

    /**
     * @var int
     *
     * @ORM\Column(name="id_egreso_stock", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idEgresoStock;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_egreso", type="date", nullable=false)
     */
    private $fechaEgreso;

    /**
     * @var string
     *
     * @ORM\Column(name="motivo", type="string", length=255, nullable=false)
     */
    private $motivo;

    /**
     * @var float
     *
     * @ORM\Column(name="cantidad_egreso", type="float", precision=10, scale=0, nullable=false)
     */
    private $cantidadEgreso;

    /**
     * @var string|null
     *
     * @ORM\Column(name="observacion", type="string", length=255, nullable=true)
     */
    private $observacion;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_alta", type="datetime", nullable=false)
     */
    private $fechaAlta;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="usuario_alta", type="datetime", nullable=false)
     */
    private $usuarioAlta;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_baja", type="datetime", nullable=true, options={"comment"="solo por error de carga"})
     */
    private $fechaBaja;

    /**
     * @var \Rama
     *
     * @ORM\ManyToOne(targetEntity="Rama")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="rama_id_rama", referencedColumnName="id_rama")
     * })
     */
    private $ramaIdRama;

    /**
     * @var \Bien
     *
     * @ORM\ManyToOne(targetEntity="Bien")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="bien_id_bien", referencedColumnName="id_bien")
     * })
     */
    private $bienIdBien;

    /**
     * @var \Responsable
     *
     * @ORM\ManyToOne(targetEntity="Responsable")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="responsable_id_responsable", referencedColumnName="id_responsable")
     * })
     */
    private $responsableIdResponsable;

    public function getIdEgresoStock(): ?int {
        return $this->idEgresoStock;
    }

    public function getFechaEgreso(): ?\DateTimeInterface {
        return $this->fechaEgreso;
    }

    public function setFechaEgreso(\DateTimeInterface $fechaEgreso): self {
        $this->fechaEgreso = $fechaEgreso;

        return $this;
    }

    public function getMotivo(): ?string {
        return $this->motivo;
    }

    public function setMotivo(string $motivo): self {
        $this->motivo = $motivo;

        return $this;
    }

    public function getCantidadEgreso(): ?float {
        return $this->cantidadEgreso;
    }

    public function setCantidadEgreso(float $cantidadEgreso): self {
        $this->cantidadEgreso = $cantidadEgreso;

        return $this;
    }

    public function getObservacion(): ?string {
        return $this->observacion;
    }

    public function setObservacion(?string $observacion): self {
        $this->observacion = $observacion;

        return $this;
    }

    public function getFechaAlta(): ?\DateTimeInterface {
        return $this->fechaAlta;
    }

    public function setFechaAlta(\DateTimeInterface $fechaAlta): self {
        $this->fechaAlta = $fechaAlta;

        return $this;
    }

    public function getUsuarioAlta(): ?\DateTimeInterface {
        return $this->usuarioAlta;
    }

    public function setUsuarioAlta(\DateTimeInterface $usuarioAlta): self {
        $this->usuarioAlta = $usuarioAlta;

        return $this;
    }

    public function getFechaBaja(): ?\DateTimeInterface {
        return $this->fechaBaja;
    }

    public function setFechaBaja(?\DateTimeInterface $fechaBaja): self {
        $this->fechaBaja = $fechaBaja;

        return $this;
    }

    public function getRamaIdRama(): ?Rama {
        return $this->ramaIdRama;
    }

    public function setRamaIdRama(?Rama $ramaIdRama): self {
        $this->ramaIdRama = $ramaIdRama;

        return $this;
    }

    public function getBienIdBien(): ?Bien {
        return $this->bienIdBien;
    }

    public function setBienIdBien(?Bien $bienIdBien): self {
        $this->bienIdBien = $bienIdBien;

        return $this;
    }

    public function getResponsableIdResponsable(): ?Responsable {
        return $this->responsableIdResponsable;
    }

    public function setResponsableIdResponsable(?Responsable $responsableIdResponsable): self {
        $this->responsableIdResponsable = $responsableIdResponsable;

        return $this;
    }

}
