<?php

namespace App\Entity;

use Doctrine\ORM\Mapping as ORM;

/**
 * Localidad
 *
 * @ORM\Table(name="localidad")
 * @ORM\Entity
 */
class Localidad
{
    /**
     * @var int
     *
     * @ORM\Column(name="id", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $id;

    /**
     * @var int
     *
     * @ORM\Column(name="cod_pcia", type="integer", nullable=false)
     */
    private $codPcia;

    /**
     * @var string
     *
     * @ORM\Column(name="nom_pcia", type="string", length=100, nullable=false)
     */
    private $nomPcia;

    /**
     * @var int
     *
     * @ORM\Column(name="cod_dpto", type="integer", nullable=false)
     */
    private $codDpto;

    /**
     * @var string
     *
     * @ORM\Column(name="nom_dpto", type="string", length=200, nullable=false)
     */
    private $nomDpto;

    /**
     * @var string
     *
     * @ORM\Column(name="cod_ase", type="string", length=45, nullable=false, options={"comment"="este es el codigo que se guarda"})
     */
    private $codAse;

    /**
     * @var string|null
     *
     * @ORM\Column(name="nombre", type="string", length=255, nullable=true)
     */
    private $nombre;

    /**
     * @var string
     *
     * @ORM\Column(name="cod_agl", type="string", length=45, nullable=false)
     */
    private $codAgl;

    /**
     * @var string
     *
     * @ORM\Column(name="nomb_agl", type="string", length=45, nullable=false, options={"comment"="aca esta nombre de la localidad"})
     */
    private $nombAgl;

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getCodPcia(): ?int
    {
        return $this->codPcia;
    }

    public function setCodPcia(int $codPcia): self
    {
        $this->codPcia = $codPcia;

        return $this;
    }

    public function getNomPcia(): ?string
    {
        return $this->nomPcia;
    }

    public function setNomPcia(string $nomPcia): self
    {
        $this->nomPcia = $nomPcia;

        return $this;
    }

    public function getCodDpto(): ?int
    {
        return $this->codDpto;
    }

    public function setCodDpto(int $codDpto): self
    {
        $this->codDpto = $codDpto;

        return $this;
    }

    public function getNomDpto(): ?string
    {
        return $this->nomDpto;
    }

    public function setNomDpto(string $nomDpto): self
    {
        $this->nomDpto = $nomDpto;

        return $this;
    }

    public function getCodAse(): ?string
    {
        return $this->codAse;
    }

    public function setCodAse(string $codAse): self
    {
        $this->codAse = $codAse;

        return $this;
    }

    public function getNombre(): ?string
    {
        return $this->nombre;
    }

    public function setNombre(?string $nombre): self
    {
        $this->nombre = $nombre;

        return $this;
    }

    public function getCodAgl(): ?string
    {
        return $this->codAgl;
    }

    public function setCodAgl(string $codAgl): self
    {
        $this->codAgl = $codAgl;

        return $this;
    }

    public function getNombAgl(): ?string
    {
        return $this->nombAgl;
    }

    public function setNombAgl(string $nombAgl): self
    {
        $this->nombAgl = $nombAgl;

        return $this;
    }

    public function __toString() {
        return strval($this->getNombre()); }
}
