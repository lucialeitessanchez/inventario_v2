<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * Movimiento
 *
 * @ORM\Table(name="movimiento", indexes={@ORM\Index(name="fk_movimiento_tipo_movimiento1_idx", columns={"tipo_movimiento_idtipo_movimiento"}), @ORM\Index(name="fk_movimiento_responsable2_idx", columns={"responsable_id_responsable_planta"}), @ORM\Index(name="fk_movimiento_responsable1_idx", columns={"responsable_id_responsable_func"}), @ORM\Index(name="fk_movimiento_bien1_idx", columns={"bien_id_bien"})})
 * @ORM\Entity(repositoryClass="App\Repository\movimientoRepository")
 */
class Movimiento
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_movimiento", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idMovimiento;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_movimiento", type="date", nullable=false)
     */
    private $fechaMovimiento;

    /**
     * @var int
     *
     * @ORM\Column(name="oficina_id_oficina", type="integer", nullable=false)
     */
    private $oficinaIdOficina;

    /**
     * @var int
     *
     * @ORM\Column(name="ubicacion_id_ubicacion", type="integer", nullable=false)
     */
    private $ubicacionIdUbicacion;

    /**
     * @var string
     *
     * @ORM\Column(name="estado_bien", type="string", length=0, nullable=false, options={"comment"="es el estado que esta en rama"})
     */
    private $estadoBien;

    /**
     * @var string|null
     *
     * @ORM\Column(name="observacion", type="string", length=255, nullable=true)
     */
    private $observacion;

    /**
     * @var string
     *
     * @ORM\Column(name="usuario_alta", type="string", length=100, nullable=false)
     */
    private $usuarioAlta;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_alta", type="datetime", nullable=false)
     */
    private $fechaAlta;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_baja", type="datetime", nullable=true, options={"comment"="baja solo por error de carga"})
     */
    private $fechaBaja;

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
     *   @ORM\JoinColumn(name="responsable_id_responsable_func", referencedColumnName="id_responsable")
     * })
     */
    private $responsableIdResponsableFunc;

    /**
     * @var \Responsable
     *
     * @ORM\ManyToOne(targetEntity="Responsable")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="responsable_id_responsable_planta", referencedColumnName="id_responsable")
     * })
     */
    private $responsableIdResponsablePlanta;

    /**
     * @var \TipoMovimiento
     *
     * @ORM\ManyToOne(targetEntity="TipoMovimiento")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="tipo_movimiento_idtipo_movimiento", referencedColumnName="idtipo_movimiento")
     * })
     */
    private $tipoMovimientoIdtipoMovimiento;

    public function getIdMovimiento(): ?int
    {
        return $this->idMovimiento;
    }

    public function getFechaMovimiento(): ?\DateTimeInterface
    {
        return $this->fechaMovimiento;
    }

    public function setFechaMovimiento(\DateTimeInterface $fechaMovimiento): self
    {
        $this->fechaMovimiento = $fechaMovimiento;

        return $this;
    }

    public function getOficinaIdOficina(): ?int
    {
        return $this->oficinaIdOficina;
    }

    public function setOficinaIdOficina(int $oficinaIdOficina): self
    {
        $this->oficinaIdOficina = $oficinaIdOficina;

        return $this;
    }

    public function getUbicacionIdUbicacion(): ?int
    {
        return $this->ubicacionIdUbicacion;
    }

    public function setUbicacionIdUbicacion(int $ubicacionIdUbicacion): self
    {
        $this->ubicacionIdUbicacion = $ubicacionIdUbicacion;

        return $this;
    }

    public function getEstadoBien(): ?string
    {
        return $this->estadoBien;
    }

    public function setEstadoBien(string $estadoBien): self
    {
        $this->estadoBien = $estadoBien;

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

    public function getUsuarioAlta(): ?string
    {
        return $this->usuarioAlta;
    }

    public function setUsuarioAlta(string $usuarioAlta): self
    {
        $this->usuarioAlta = $usuarioAlta;

        return $this;
    }

    public function getFechaAlta(): ?\DateTimeInterface
    {
        return $this->fechaAlta;
    }

    public function setFechaAlta(\DateTimeInterface $fechaAlta): self
    {
        $this->fechaAlta = $fechaAlta;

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

    public function getBienIdBien(): ?Bien
    {
        return $this->bienIdBien;
    }

    public function setBienIdBien(?Bien $bienIdBien): self
    {
        $this->bienIdBien = $bienIdBien;

        return $this;
    }

    public function getResponsableIdResponsableFunc(): ?Responsable
    {
        return $this->responsableIdResponsableFunc;
    }

    public function setResponsableIdResponsableFunc(?Responsable $responsableIdResponsableFunc): self
    {
        $this->responsableIdResponsableFunc = $responsableIdResponsableFunc;

        return $this;
    }

    public function getResponsableIdResponsablePlanta(): ?Responsable
    {
        return $this->responsableIdResponsablePlanta;
    }

    public function setResponsableIdResponsablePlanta(?Responsable $responsableIdResponsablePlanta): self
    {
        $this->responsableIdResponsablePlanta = $responsableIdResponsablePlanta;

        return $this;
    }

    public function getTipoMovimientoIdtipoMovimiento(): ?TipoMovimiento
    {
        return $this->tipoMovimientoIdtipoMovimiento;
    }

    public function setTipoMovimientoIdtipoMovimiento(?TipoMovimiento $tipoMovimientoIdtipoMovimiento): self
    {
        $this->tipoMovimientoIdtipoMovimiento = $tipoMovimientoIdtipoMovimiento;

        return $this;
    }


}
