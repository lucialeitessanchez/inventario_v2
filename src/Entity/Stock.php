<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * Stock
 *
 * @ORM\Table(name="stock", indexes={@ORM\Index(name="fk_stock_rama1_idx", columns={"rama_id_rama"})})
 * @ORM\Entity
 */
class Stock
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_stock", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idStock;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_stock", type="datetime", nullable=false)
     */
    private $fechaStock;

    /**
     * @var float
     *
     * @ORM\Column(name="stock_administrativo", type="float", precision=10, scale=0, nullable=false)
     */
    private $stockAdministrativo;

    /**
     * @var float
     *
     * @ORM\Column(name="stock_fisico", type="float", precision=10, scale=0, nullable=false)
     */
    private $stockFisico;

    /**
     * @var float
     *
     * @ORM\Column(name="stock_minimo", type="float", precision=10, scale=0, nullable=false)
     */
    private $stockMinimo;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_actualizacion", type="datetime", nullable=false)
     */
    private $fechaActualizacion;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="usuario_actualizacion", type="datetime", nullable=false)
     */
    private $usuarioActualizacion;

    /**
     * @var \Rama
     *
     * @ORM\ManyToOne(targetEntity="Rama")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="rama_id_rama", referencedColumnName="id_rama")
     * })
     */
    private $ramaIdRama;

    public function getIdStock(): ?int
    {
        return $this->idStock;
    }

    public function getFechaStock(): ?\DateTimeInterface
    {
        return $this->fechaStock;
    }

    public function setFechaStock(\DateTimeInterface $fechaStock): self
    {
        $this->fechaStock = $fechaStock;

        return $this;
    }

    public function getStockAdministrativo(): ?float
    {
        return $this->stockAdministrativo;
    }

    public function setStockAdministrativo(float $stockAdministrativo): self
    {
        $this->stockAdministrativo = $stockAdministrativo;

        return $this;
    }

    public function getStockFisico(): ?float
    {
        return $this->stockFisico;
    }

    public function setStockFisico(float $stockFisico): self
    {
        $this->stockFisico = $stockFisico;

        return $this;
    }

    public function getStockMinimo(): ?float
    {
        return $this->stockMinimo;
    }

    public function setStockMinimo(float $stockMinimo): self
    {
        $this->stockMinimo = $stockMinimo;

        return $this;
    }

    public function getFechaActualizacion(): ?\DateTimeInterface
    {
        return $this->fechaActualizacion;
    }

    public function setFechaActualizacion(\DateTimeInterface $fechaActualizacion): self
    {
        $this->fechaActualizacion = $fechaActualizacion;

        return $this;
    }

    public function getUsuarioActualizacion(): ?\DateTimeInterface
    {
        return $this->usuarioActualizacion;
    }

    public function setUsuarioActualizacion(\DateTimeInterface $usuarioActualizacion): self
    {
        $this->usuarioActualizacion = $usuarioActualizacion;

        return $this;
    }

    public function getRamaIdRama(): ?Rama
    {
        return $this->ramaIdRama;
    }

    public function setRamaIdRama(?Rama $ramaIdRama): self
    {
        $this->ramaIdRama = $ramaIdRama;

        return $this;
    }


}
