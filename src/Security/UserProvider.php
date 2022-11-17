<?php
namespace App\Security;

use Symfony\Component\Security\Core\User\UserProviderInterface;
use Symfony\Component\Security\Core\User\UserInterface;
use Symfony\Component\Security\Core\Exception\UsernameNotFoundException;
use Symfony\Component\Security\Core\Exception\UnsupportedUserException;
use Symfony\Component\HttpFoundation\Session\Session;
use MDS\UsuarioBundle\Entity\Sistema;
use MDS\NuevaOportunidadBundle\Exception\GroupNotSetException;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Component\HttpFoundation\RequestStack;
use App\Entity\User;
use App\Security\User as UserSecurity;
use Symfony\Component\Security\Core\User\PasswordUpgraderInterface;

class UserProvider implements UserProviderInterface,PasswordUpgraderInterface {

    private $em;
    private $permisos_to_roles;
    private $container;
    private $request;

    function __construct(EntityManagerInterface $em, RequestStack $requestStack) {
        $this->em = $em;
        $this->request = $requestStack->getCurrentRequest();
    }

    public function loadUserByUsername($username): UserInterface {
  
        $usuario = $this->em->getRepository(User::class)->findOneBy(array('username' => $username)); //consulta la entidad
        
        if ($usuario ) {
            
            // completamos los datos requeridos por WebserviceUser por los obtenidos desde el webservice.
            $id =  $usuario->getId();
            $username = $usuario->getUsername();
            $password = $usuario->getPassword();

            $email = $usuario->getEmail();
            $salt = null;
            $oficina = $usuario->getOficinaIdOficina();
            $roles = [];
            foreach($usuario->getRoles() as $rol)
                $roles[] = $rol->getIdRol(); 

            //return User::newFromEntity($usuario);
            
            //throw new UnsupportedUserException(sprintf('"%s" No tiene permisos para acceder al sistema "$s".', print_r($roles,1),$sistema->getSistemaNombre()));
            $user = new UserSecurity($id,$username, $password, $email,$oficina, $roles); //aca guarda en la clase de seguridad
            return $user;
        } 
        
        throw new UsernameNotFoundException(sprintf('Username "%s" does not exist.', $username));
    }

    public function refreshUser(UserInterface $user)
    {
        if (!$user instanceof UserSecurity) {
            throw new UnsupportedUserException(sprintf('Invalid user class "%s".', get_class($user)));
        }
//echo 'hola';
        return $user;
    }

    public function loadUserByIdentifier(string $identifier): UserInterface
    {
        // Load a User object from your data source or throw UserNotFoundException.
        // The $identifier argument is whatever value is being returned by the
        // getUserIdentifier() method in your User class.
        
        //throw new UserNotFoundException('No tiene acceso para acceder al sistema');
        return $this->loadUserByUsername($identifier);
    }



    public function supportsClass($class) {
        //echo $class;
        return $class === UserSecurity::class;
    }

    public function setRequest($r) {
        
    }

    public function upgradePassword(UserInterface $user, string $newHashedPassword): void
    {
        // set the new hashed password on the User object
        $usuario = $this->em->getRepository(User::class)->findOneBy(array('username' => $user->getUsername())); 
        $usuario->setPassword($newHashedPassword);
        $this->em->persist($usuario);
        $this->em->flush();
        // ... store the new password
    }
}