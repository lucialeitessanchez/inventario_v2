<?php

namespace App\Entity;

use Doctrine\ORM\Mapping as ORM;

/**
 * Ubicacion
 *
 * @ORM\Table(name="ubicacion", indexes={@ORM\Index(name="fk_ubicacion_localidad1_idx", columns={"localidad_id"})})
 * @ORM\Entity
 */
class Ubicacion
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_ubicacion", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idUbicacion;

    /**
     * @var string|null
     *
     * @ORM\Column(name="calle", type="string", length=150, nullable=true)
     */
    private $calle;

    /**
     * @var string
     *
     * @ORM\Column(name="nro_", type="string", length=45, nullable=false)
     */
    private $nro;

    /**
     * @var string
     *
     * @ORM\Column(name="observacion", type="string", length=255, nullable=false)
     */
    private $observacion;

    /**
     * @var \Localidad
     *
     * @ORM\ManyToOne(targetEntity="Localidad")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="localidad_id", referencedColumnName="id")
     * })
     */
    private $localidad;

    public function getIdUbicacion(): ?int
    {
        return $this->idUbicacion;
    }

    public function getCalle(): ?string
    {
        return $this->calle;
    }

    public function setCalle(?string $calle): self
    {
        $this->calle = $calle;

        return $this;
    }

    public function getNro(): ?string
    {
        return $this->nro;
    }

    public function setNro(string $nro): self
    {
        $this->nro = $nro;

        return $this;
    }

    public function getObservacion(): ?string
    {
        return $this->observacion;
    }

    public function setObservacion(string $observacion): self
    {
        $this->observacion = $observacion;

        return $this;
    }

    public function getLocalidad(): ?Localidad
    {
        return $this->localidad;
    }

    public function setLocalidad(?Localidad $localidad): self
    {
        $this->localidad = $localidad;

        return $this;
    }

  public function __toString() {
        return strval($this->getCalle()." ".strval($this->getNro())); }

}
