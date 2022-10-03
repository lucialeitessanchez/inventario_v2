<?php

namespace App\Entity;

use Doctrine\ORM\Mapping as ORM;

/**
 * UserRol
 *
 * @ORM\Table(name="user_rol", indexes={@ORM\Index(name="fk_user_has_rol_user1_idx", columns={"user"}), @ORM\Index(name="fk_user_has_rol_rol1_idx", columns={"rol"})})
 * @ORM\Entity
 */
class UserRol
{
    /**
     * @var string
     *
     * @ORM\Column(name="user_rol_id", type="string", length=45, nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $userRolId;

    /**
     * @var \Rol
     *
     * @ORM\ManyToOne(targetEntity="Rol")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="rol", referencedColumnName="idrol")
     * })
     */
    private $rol;

    /**
     * @var \User
     *
     * @ORM\ManyToOne(targetEntity="User")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="user", referencedColumnName="id")
     * })
     */
    private $user;

    public function getUserRolId(): ?string
    {
        return $this->userRolId;
    }

    public function getRol(): ?Rol
    {
        return $this->rol;
    }

    public function setRol(?Rol $rol): self
    {
        $this->rol = $rol;

        return $this;
    }

    public function getUser(): ?User
    {
        return $this->user;
    }

    public function setUser(?User $user): self
    {
        $this->user = $user;

        return $this;
    }


}
