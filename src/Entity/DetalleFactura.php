<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * DetalleFactura
 *
 * @ORM\Table(name="detalle_factura", indexes={@ORM\Index(name="fk_detalle_factura_cabecera_factura_idx", columns={"cabecera_factura_id_cabecera_factura"})})
 * @ORM\Entity
 */
class DetalleFactura
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_detalle_factura", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idDetalleFactura;

    /**
     * @var string
     *
     * @ORM\Column(name="descripcion", type="string", length=255, nullable=false)
     */
    private $descripcion;

    /**
     * @var float
     *
     * @ORM\Column(name="importe_unitario", type="float", precision=10, scale=0, nullable=false)
     */
    private $importeUnitario;

    /**
     * @var int
     *
     * @ORM\Column(name="cantidad", type="integer", nullable=false)
     */
    private $cantidad;

    /**
     * @var string|null
     *
     * @ORM\Column(name="observacion", type="string", length=255, nullable=true)
     */
    private $observacion;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_baja", type="datetime", nullable=true, options={"comment"="baja por error de carga"})
     */
    private $fechaBaja;

    /**
     * @var \CabeceraFactura
     *
     * @ORM\ManyToOne(targetEntity="CabeceraFactura")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="cabecera_factura_id_cabecera_factura", referencedColumnName="id_cabecera_factura")
     * })
     */
    private $cabeceraFacturaIdCabeceraFactura;

    public function getIdDetalleFactura(): ?int
    {
        return $this->idDetalleFactura;
    }

    public function getDescripcion(): ?string
    {
        return $this->descripcion;
    }

    public function setDescripcion(string $descripcion): self
    {
        $this->descripcion = $descripcion;

        return $this;
    }

    public function getImporteUnitario(): ?float
    {
        return $this->importeUnitario;
    }

    public function setImporteUnitario(float $importeUnitario): self
    {
        $this->importeUnitario = $importeUnitario;

        return $this;
    }

    public function getCantidad(): ?int
    {
        return $this->cantidad;
    }

    public function setCantidad(int $cantidad): self
    {
        $this->cantidad = $cantidad;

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

    public function getCabeceraFacturaIdCabeceraFactura(): ?CabeceraFactura
    {
        return $this->cabeceraFacturaIdCabeceraFactura;
    }

    public function setCabeceraFacturaIdCabeceraFactura(?CabeceraFactura $cabeceraFacturaIdCabeceraFactura): self
    {
        $this->cabeceraFacturaIdCabeceraFactura = $cabeceraFacturaIdCabeceraFactura;

        return $this;
    }


}
