<?php

namespace App\Security;

use Exception;
use Symfony\Component\Security\Core\User\UserInterface;
use Symfony\Component\Security\Core\User\PasswordAuthenticatedUserInterface;
class User implements UserInterface, PasswordAuthenticatedUserInterface, \Serializable
{
    private $id;

    private $username;

    private $oficina;

    private $email;

    private $roles = [];

    private $password;

    function __construct( $id,$username, $password, $email,$oficina,$roles ) 
    {
        $this->id = $id;
        $this->username=$username;
        $this->password = $password;
        $this->email=$email;
        $this->oficina=$oficina;
        $this->roles = $roles;
        
        
    }

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getUserIdentifier(): ?string
    {
        return $this->getId();
    }
    
    public function getPassword(): ?string
    {
        return $this->password;
    }
    
    public function getEmail(): ?string
    {
        return $this->email;
    }

    public function getOficina(): ?string
    {
        return $this->oficina;
    }

    public function setId(int $id): self
    {
        $this->id = $id;
        return $this;
    }
    public function setUsername(string $username): self
    {
        $this->username = $username;
        return $this;
    }

    public function setOficina(string $oficina): self
    {
        $this->oficina = $oficina;
        return $this;
    }

    public function setEmail(string $email): self
    {
        $this->email = $email;
        return $this;
    }

    
    /**
     * A visual identifier that represents this user.
     *
     * @see UserInterface
     */
    public function getUsername(): string
    {
        return (string) $this->username;
    }
    
    /**
     * @see UserInterface
     */
    public function getRoles(): array
    {
        return $this->roles;
    }
    
    public function setRoles(array $roles): self
    {
        $this->roles = $roles;
        return $this;
    }
    
    
    /**
     * @see UserInterface
     */
    public function getSalt()
    {
        // not needed for apps that do not check user passwords
    }
    
    /**
     * @see UserInterface
     */
    public function eraseCredentials()
    {
        // If you store any temporary, sensitive data on the user, clear it here
        // $this->plainPassword = null;
    }

    public function __toString() {
        return strval($this->getUsername()); }

    public function serialize()
    {
        return serialize([
            'id' => $this->getId(),
            'email' => $this->getEmail(),
            'username' => $this->getUsername(),
            'roles' => $this->getRoles(),
            'oficina' => $this->getOficina(),
        ]);
    }
    
    public function unserialize($data)
    {
        $unserialized = unserialize($data);
    
        $this
            ->setId($unserialized['id'])
            ->setEmail($unserialized['email'])
            ->setUsername($unserialized['username'])
            ->setRoles($unserialized['roles'])
            ->setOficina($unserialized['oficina']);
    }
}
