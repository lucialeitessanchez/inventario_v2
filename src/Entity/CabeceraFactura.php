<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * CabeceraFactura
 *
 * @ORM\Table(name="cabecera_factura", indexes={@ORM\Index(name="fk_cabecera_factura_proveedor1_idx", columns={"proveedor_id_proveedor"})})
 * @ORM\Entity
 */
class CabeceraFactura
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_cabecera_factura", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idCabeceraFactura;

    /**
     * @var string|null
     *
     * @ORM\Column(name="nro_factura", type="string", length=45, nullable=true)
     */
    private $nroFactura;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_factura", type="date", nullable=false)
     */
    private $fechaFactura;

    /**
     * @var float
     *
     * @ORM\Column(name="importe_total", type="float", precision=10, scale=0, nullable=false)
     */
    private $importeTotal;

    /**
     * @var string|null
     *
     * @ORM\Column(name="observacion", type="string", length=255, nullable=true)
     */
    private $observacion;

    /**
     * @var string
     *
     * @ORM\Column(name="usuario_alta", type="string", length=45, nullable=false)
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
     * @ORM\Column(name="fecha_baja", type="datetime", nullable=true, options={"comment"="baja por error de carga"})
     */
    private $fechaBaja;

    /**
     * @var \Proveedor
     *
     * @ORM\ManyToOne(targetEntity="Proveedor")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="proveedor_id_proveedor", referencedColumnName="id_proveedor")
     * })
     */
    private $proveedorIdProveedor;

    public function getIdCabeceraFactura(): ?int
    {
        return $this->idCabeceraFactura;
    }

    public function getNroFactura(): ?string
    {
        return $this->nroFactura;
    }

    public function setNroFactura(?string $nroFactura): self
    {
        $this->nroFactura = $nroFactura;

        return $this;
    }

    public function getFechaFactura(): ?\DateTimeInterface
    {
        return $this->fechaFactura;
    }

    public function setFechaFactura(\DateTimeInterface $fechaFactura): self
    {
        $this->fechaFactura = $fechaFactura;

        return $this;
    }

    public function getImporteTotal(): ?float
    {
        return $this->importeTotal;
    }

    public function setImporteTotal(float $importeTotal): self
    {
        $this->importeTotal = $importeTotal;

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

    public function getProveedorIdProveedor(): ?Proveedor
    {
        return $this->proveedorIdProveedor;
    }

    public function setProveedorIdProveedor(?Proveedor $proveedorIdProveedor): self
    {
        $this->proveedorIdProveedor = $proveedorIdProveedor;

        return $this;
    }

    public function __toString() {
        return strval($this->getNroFactura()); }
}
