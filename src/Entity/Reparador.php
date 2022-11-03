<?php

namespace App\Entity;

use Doctrine\ORM\Mapping as ORM;

/**
 * Reparador
 *
 * @ORM\Table(name="reparador")
 * @ORM\Entity
 */
class Reparador
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_reparador", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idReparador;

    /**
     * @var string
     *
     * @ORM\Column(name="reparador", type="string", length=255, nullable=false)
     */
    private $reparador;

    /**
     * @var string
     *
     * @ORM\Column(name="domicilio_reparador", type="string", length=255, nullable=false)
     */
    private $domicilioReparador;

    /**
     * @var string
     *
     * @ORM\Column(name="contacto_reparador", type="string", length=255, nullable=false)
     */
    private $contactoReparador;

    /**
     * @var string|null
     *
     * @ORM\Column(name="telefono_reparador", type="string", length=45, nullable=true)
     */
    private $telefonoReparador;

    /**
     * @var string|null
     *
     * @ORM\Column(name="email_reparador", type="string", length=45, nullable=true)
     */
    private $emailReparador;

    public function getIdReparador(): ?int
    {
        return $this->idReparador;
    }

    public function getReparador(): ?string
    {
        return $this->reparador;
    }

    public function setReparador(string $reparador): self
    {
        $this->reparador = $reparador;

        return $this;
    }

    public function getDomicilioReparador(): ?string
    {
        return $this->domicilioReparador;
    }

    public function setDomicilioReparador(string $domicilioReparador): self
    {
        $this->domicilioReparador = $domicilioReparador;

        return $this;
    }

    public function getContactoReparador(): ?string
    {
        return $this->contactoReparador;
    }

    public function setContactoReparador(string $contactoReparador): self
    {
        $this->contactoReparador = $contactoReparador;

        return $this;
    }

    public function getTelefonoReparador(): ?string
    {
        return $this->telefonoReparador;
    }

    public function setTelefonoReparador(?string $telefonoReparador): self
    {
        $this->telefonoReparador = $telefonoReparador;

        return $this;
    }

    public function getEmailReparador(): ?string
    {
        return $this->emailReparador;
    }

    public function setEmailReparador(?string $emailReparador): self
    {
        $this->emailReparador = $emailReparador;

        return $this;
    }

    public function __toString() {
        return strval($this->getReparador()); }


}
