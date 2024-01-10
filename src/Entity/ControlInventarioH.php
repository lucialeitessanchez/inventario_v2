<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * ControlInventarioH
 *
 * @ORM\Table(name="control_inventario_h")
 * @ORM\Entity
 */
class ControlInventarioH {

    /**
     * @var int
     *
     * @ORM\Column(name="id_control", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idControl;

    /**
     * @var \Bien
     *
     * @ORM\ManyToOne(targetEntity="Bien")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="bien_id_bien", referencedColumnName="id_bien")
     * })
     */
    private $bienIdBien;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_control", type="date", nullable=true)
     */
    private $fechaControl;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_alta", type="datetime", nullable=false)
     */
    private $fechaAlta;

    /**
     * @var \User
     *
     * @ORM\ManyToOne(targetEntity="User")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="id_user", referencedColumnName="id")
     * })
     */
    private $idUser;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_baja", type="date", nullable=true)
     */
    private $fechaBaja;

    public function getIdControl(): ?int {
        return $this->idControl;
    }

    public function getFechaControl(): ?\DateTimeInterface {
        return $this->fechaControl;
    }

    public function setFechaControl(\DateTimeInterface $fechaControl): self {
        $this->fechaControl = $fechaControl;

        return $this;
    }

    public function getFechaAlta(): ?\DateTimeInterface {
        return $this->fechaAlta;
    }

    public function setFechaAlta(\DateTimeInterface $fechaAlta): self {
        $this->fechaAlta = $fechaAlta;

        return $this;
    }

    public function getBienIdBien(): ?Bien {
        return $this->bienIdBien;
    }

    public function setBienIdBien(?Bien $bienIdBien): self {
        $this->bienIdBien = $bienIdBien;

        return $this;
    }

    public function getIdUser(): ?User {
        return $this->idUser;
    }

    public function setIdUser(?User $idUser): self {
        $this->idUser = $idUser;

        return $this;
    }

    public function getFechaBaja(): ?\DateTimeInterface {
        return $this->fechaBaja;
    }

    public function setFechaBaja(\DateTimeInterface $fechaBaja): self {
        $this->fechaControl = $fechaBaja;

        return $this;
    }

    /*  public function __toString() {
      return strval($this->getNombreTipo()); }
     */
}
