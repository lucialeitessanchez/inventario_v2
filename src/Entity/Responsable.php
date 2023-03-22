<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;
use Doctrine\Common\Collections\ArrayCollection;
use Doctrine\Common\Collections\Collection;

/**
 * Responsable
 *
 * @ORM\Table(name="responsable", indexes={@ORM\Index(name="fk_responsable_oficina1_idx", columns={"oficina_id_oficina"}), @ORM\Index(name="fk_responsable_area1_idx", columns={"area_id_area"})})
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
     * @ORM\Column(name="nombre", type="string", length=255, nullable=false)
     */
    private $nombre;

    /**
     * @var int|null
     *
     * @ORM\Column(name="dni", type="integer", nullable=true)
     */
    private $dni;

    /**
     * @var bool|null
     *
     * @ORM\Column(name="funcionario", type="boolean", nullable=true)
     */
    private $funcionario;

    /**
     * @var string|null
     *
     * @ORM\Column(name="cargo", type="string", length=255, nullable=true)
     */
    private $cargo;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_baja", type="datetime", nullable=true)
     */
    private $fechaBaja;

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
     * @var \Oficina
     *
     * @ORM\ManyToOne(targetEntity="Oficina")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="oficina_id_oficina", referencedColumnName="id_oficina")
     * })
     */
    private $oficinaIdOficina;

        /**
     * @var \User
     *
     * @ORM\ManyToOne(targetEntity="User")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="user_id", referencedColumnName="id")
     * })
     */
    private $user_id;
    


    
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

    public function setFuncionario(?bool $funcionario): self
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

    public function getAreaIdArea(): ?Area
    {
        return $this->areaIdArea;
    }

    public function setAreaIdArea(?Area $areaIdArea): self
    {
        $this->areaIdArea = $areaIdArea;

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
    
      public function getUserId(): ?User
    {
        return $this->user_id;
    }

    public function setUserId(?User $user_id): self
    {
        $this->user_id = $user_id;

        return $this;
    }





public function __toString() {
        return strval($this->getNombre()); }
}
