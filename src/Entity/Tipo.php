<?php

namespace App\Entity;

use Doctrine\ORM\Mapping as ORM;

/**
 * Tipo
 *
 * @ORM\Table(name="tipo")
 * @ORM\Entity
 */
class Tipo
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_tipo", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idTipo;

    /**
     * @var string
     *
     * @ORM\Column(name="nombre_tipo", type="string", length=100, nullable=false)
     */
    private $nombreTipo;

    /**
     * @var string
     *
     * @ORM\Column(name="clasificacion", type="string", length=0, nullable=false)
     */
    private $clasificacion;

    public function getIdTipo(): ?int
    {
        return $this->idTipo;
    }

    public function getNombreTipo(): ?string
    {
        return $this->nombreTipo;
    }

    public function setNombreTipo(string $nombreTipo): self
    {
        $this->nombreTipo = $nombreTipo;

        return $this;
    }

    public function getClasificacion(): ?string
    {
        return $this->clasificacion;
    }

    public function setClasificacion(string $clasificacion): self
    {
        $this->clasificacion = $clasificacion;

        return $this;
    }

    public function __toString() {
        return strval($this->getNombreTipo()); }


}
