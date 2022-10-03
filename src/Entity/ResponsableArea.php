<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * ResponsableArea
 *
 * @ORM\Table(name="responsable_area")
 * @ORM\Entity
 */
class ResponsableArea
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_responsable_area", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idResponsableArea;

    /**
     * @var string
     *
     * @ORM\Column(name="responsable_id_responsable", type="string", length=45, nullable=false)
     */
    private $responsableIdResponsable;

    /**
     * @var string
     *
     * @ORM\Column(name="area", type="string", length=45, nullable=false)
     */
    private $area;

    /**
     * @var string
     *
     * @ORM\Column(name="cargo", type="string", length=45, nullable=false)
     */
    private $cargo;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_baja", type="datetime", nullable=true)
     */
    private $fechaBaja;

    public function getIdResponsableArea(): ?int
    {
        return $this->idResponsableArea;
    }

    public function getResponsableIdResponsable(): ?string
    {
        return $this->responsableIdResponsable;
    }

    public function setResponsableIdResponsable(string $responsableIdResponsable): self
    {
        $this->responsableIdResponsable = $responsableIdResponsable;

        return $this;
    }

    public function getArea(): ?string
    {
        return $this->area;
    }

    public function setArea(string $area): self
    {
        $this->area = $area;

        return $this;
    }

    public function getCargo(): ?string
    {
        return $this->cargo;
    }

    public function setCargo(string $cargo): self
    {
        $this->cargo = $cargo;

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


}
