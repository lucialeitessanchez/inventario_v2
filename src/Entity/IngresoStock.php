<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * IngresoStock
 *
 * @ORM\Table(name="ingreso_stock", indexes={@ORM\Index(name="fk_ingreso_stock_rama1_idx", columns={"rama_id_rama"}),@ORM\Index(name="fk_responsable_id_responsable", columns={"responsable_id_responsable"}),@ORM\Index(name="fk_bien_id_bien", columns={"bien_id_bien"})})
 * @ORM\Entity
 */
class IngresoStock {

    /**
     * @var int
     *
     * @ORM\Column(name="id_ingreso_stock", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idIngresoStock;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_ingreso", type="date", nullable=false)
     */
    private $fechaIngreso;

    /**
     * @var float
     *
     * @ORM\Column(name="cantidad_ingreso", type="float", precision=10, scale=0, nullable=false)
     */
    private $cantidadIngreso;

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
     * @var string
     *
     * @ORM\Column(name="usuario_alta", type="string", length=100, nullable=false)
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
     *   @ORM\JoinColumn(name="bien_id_bien",  nullable=true, referencedColumnName="id_bien")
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

    public function getIdIngresoStock(): ?int {
        return $this->idIngresoStock;
    }

    public function getFechaIngreso(): ?\DateTimeInterface {
        return $this->fechaIngreso;
    }

    public function setFechaIngreso(\DateTimeInterface $fechaIngreso): self {
        $this->fechaIngreso = $fechaIngreso;

        return $this;
    }

    public function getCantidadIngreso(): ?float {
        return $this->cantidadIngreso;
    }

    public function setCantidadIngreso(float $cantidadIngreso): self {
        $this->cantidadIngreso = $cantidadIngreso;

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

    public function getUsuarioAlta(): ?string {
        return $this->usuarioAlta;
    }

    public function setUsuarioAlta(string $usuarioAlta): self {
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

    public function getBienIdBien(): ?Bien {
        return $this->bienIdBien;
    }

    public function setBienIdBien(?Bien $bienIdBien): self {
        $this->bienIdBien = $bienIdBien;

        return $this;
    }

    public function getRamaIdRama(): ?Rama {
        return $this->ramaIdRama;
    }

    public function setRamaIdRama(?Rama $ramaIdRama): self {
        $this->ramaIdRama = $ramaIdRama;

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
