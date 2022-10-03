<?php

namespace App\Entity;

use Doctrine\ORM\Mapping as ORM;

/**
 * TipoAdquisicion
 *
 * @ORM\Table(name="tipo_adquisicion")
 * @ORM\Entity
 */
class TipoAdquisicion
{
    /**
     * @var int
     *
     * @ORM\Column(name="idtipo_adquisicion", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idtipoAdquisicion;

    /**
     * @var string
     *
     * @ORM\Column(name="tipo_adquisicion", type="string", length=255, nullable=false)
     */
    private $tipoAdquisicion;

    public function getIdtipoAdquisicion(): ?int
    {
        return $this->idtipoAdquisicion;
    }

    public function getTipoAdquisicion(): ?string
    {
        return $this->tipoAdquisicion;
    }

    public function setTipoAdquisicion(string $tipoAdquisicion): self
    {
        $this->tipoAdquisicion = $tipoAdquisicion;

        return $this;
    }

    public function __toString() {
        return strval($this->getTipoAdquisicion()); }
}
