<?php

namespace App\Entity;

use Doctrine\ORM\Mapping as ORM;

/**
 * Rol
 *
 * @ORM\Table(name="rol")
 * @ORM\Entity
 */
class Rol
{
    /**
     * @var string
     *
     * @ORM\Column(name="idrol", type="string", length=45, nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idrol;

    /**
     * @var string|null
     *
     * @ORM\Column(name="rol_descripcion", type="string", length=45, nullable=true)
     */
    private $rolDescripcion;

    public function getIdrol(): ?string
    {
        return $this->idrol;
    }

    public function getRolDescripcion(): ?string
    {
        return $this->rolDescripcion;
    }

    public function setRolDescripcion(?string $rolDescripcion): self
    {
        $this->rolDescripcion = $rolDescripcion;

        return $this;
    }

    public function __toString() {
        return strval($this->getIdRol()); }

}
