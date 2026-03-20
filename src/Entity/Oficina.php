<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * Oficina
 *
 * @ORM\Table(name="oficina", indexes={@ORM\Index(name="fk_oficina_ubicacion1_idx", columns={"ubicacion_id_ubicacion"}), @ORM\Index(name="fk_oficina_area1_idx", columns={"area_id_area"})})
 * @ORM\Entity
 */
class Oficina {

    /**
     * @var int
     *
     * @ORM\Column(name="id_oficina", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idOficina;

    /**
     * @var string
     *
     * @ORM\Column(name="nombre_oficina", type="string", length=255, nullable=false)
     */
    private $nombreOficina;

    /**
     * @var \Area
     *
     * @ORM\ManyToOne(targetEntity="Area")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="area_id_area", referencedColumnName="id_area")
     * })
     */
    private $areaIdArea;

    /**
     * @var \Ubicacion
     *
     * @ORM\ManyToOne(targetEntity="Ubicacion")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="ubicacion_id_ubicacion", referencedColumnName="id_ubicacion")
     * })
     */
    private $ubicacionIdUbicacion;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_baja", type="datetime", nullable=true)
     */
    private $fechaBaja;

    public function getIdOficina(): ?int {
        return $this->idOficina;
    }

    public function getNombreOficina(): ?string {
        return $this->nombreOficina;
    }

    public function setNombreOficina(string $nombreOficina): self {
        $this->nombreOficina = $nombreOficina;

        return $this;
    }

    public function getAreaIdArea(): ?Area {
        return $this->areaIdArea;
    }

    public function setAreaIdArea(?Area $areaIdArea): self {
        $this->areaIdArea = $areaIdArea;

        return $this;
    }

    public function getUbicacionIdUbicacion(): ?Ubicacion {
        return $this->ubicacionIdUbicacion;
    }

    public function setUbicacionIdUbicacion(?Ubicacion $ubicacionIdUbicacion): self {
        $this->ubicacionIdUbicacion = $ubicacionIdUbicacion;

        return $this;
    }

    public function getFechaBaja(): ?\DateTimeInterface {
        return $this->fechaBaja;
    }

    public function setFechaBaja(?\DateTimeInterface $fechaBaja): self {
        $this->fechaBaja = $fechaBaja;

        return $this;
    }

    public function __toString() {
        return strval($this->getNombreOficina());
    }

}
