<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * Responsable
 *
 * @ORM\Table(name="responsable", indexes={@ORM\Index(name="fk_responsable_responsable_area1_idx", columns={"responsable_area_id_responsable_area"}), @ORM\Index(name="fk_responsable_oficina1_idx", columns={"oficina_id_oficina"})})
 * @ORM\Entity
 */
class Responsable
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_responsable", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idResponsable;

    /**
     * @var string
     *
     * @ORM\Column(name="nombre", type="string", length=45, nullable=false)
     */
    private $nombre;

    /**
     * @var int|null
     *
     * @ORM\Column(name="dni", type="integer", nullable=true)
     */
    private $dni;

    /**
     * @var bool
     *
     * @ORM\Column(name="funcionario", type="boolean", nullable=false)
     */
    private $funcionario;

    /**
     * @var string|null
     *
     * @ORM\Column(name="cargo", type="string", length=45, nullable=true)
     */
    private $cargo;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_baja", type="datetime", nullable=true)
     */
    private $fechaBaja;

    /**
     * @var \Oficina
     *
     * @ORM\ManyToOne(targetEntity="Oficina")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="oficina_id_oficina", referencedColumnName="id_oficina")
     * })
     */
    private $oficinaIdOficina;

    /**
     * @var \ResponsableArea
     *
     * @ORM\ManyToOne(targetEntity="ResponsableArea")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="responsable_area_id_responsable_area", referencedColumnName="id_responsable_area")
     * })
     */
    private $responsableAreaIdResponsableArea;

    public function getIdResponsable(): ?int
    {
        return $this->idResponsable;
    }

    public function getNombre(): ?string
    {
        return $this->nombre;
    }

    public function setNombre(string $nombre): self
    {
        $this->nombre = $nombre;

        return $this;
    }

    public function getDni(): ?int
    {
        return $this->dni;
    }

    public function setDni(?int $dni): self
    {
        $this->dni = $dni;

        return $this;
    }

    public function isFuncionario(): ?bool
    {
        return $this->funcionario;
    }

    public function setFuncionario(bool $funcionario): self
    {
        $this->funcionario = $funcionario;

        return $this;
    }

    public function getCargo(): ?string
    {
        return $this->cargo;
    }

    public function setCargo(?string $cargo): self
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

    public function getOficinaIdOficina(): ?Oficina
    {
        return $this->oficinaIdOficina;
    }

    public function setOficinaIdOficina(?Oficina $oficinaIdOficina): self
    {
        $this->oficinaIdOficina = $oficinaIdOficina;

        return $this;
    }

    public function getResponsableAreaIdResponsableArea(): ?ResponsableArea
    {
        return $this->responsableAreaIdResponsableArea;
    }

    public function setResponsableAreaIdResponsableArea(?ResponsableArea $responsableAreaIdResponsableArea): self
    {
        $this->responsableAreaIdResponsableArea = $responsableAreaIdResponsableArea;

        return $this;
    }


}
