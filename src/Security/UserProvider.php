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


class UserProvider implements UserProviderInterface {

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
        
        
        if ($usuario && $usuario->getIsActive()) {
            
            // completamos los datos requeridos por WebserviceUser por los obtenidos desde el webservice.
            $id =  $usuario->getId();
            $username = $usuario->getUsername();
            $password = $usuario->getPassword();
            $email = $usuario->getEmail();
            $salt = null;
            $oficina = $usuario->getOficina();
            $roles = [];
            foreach($usuario->getRoles() as $rol)
                $roles[] = $rol->getIdRol(); 

            //return User::newFromEntity($usuario);
            
            //throw new UnsupportedUserException(sprintf('"%s" No tiene permisos para acceder al sistema "$s".', print_r($roles,1),$sistema->getSistemaNombre()));
            $user = new User($id,$username, $password, $email, $roles,$usuario->getIsActive(),$oficina); //aca guarda en la clase de seguridad
            return $user;
        } 
        
        throw new UsernameNotFoundException(sprintf('Username "%s" does not exist.', $username));
    }

    public function refreshUser(UserInterface $user)
    {
        if (!$user instanceof User) {
            throw new UnsupportedUserException(sprintf('Invalid user class "%s".', get_class($user)));
        }

        return $user;
    }

    public function loadUserByIdentifier(string $identifier): UserInterface
    {
        // Load a User object from your data source or throw UserNotFoundException.
        // The $identifier argument is whatever value is being returned by the
        // getUserIdentifier() method in your User class.
        
        //throw new UserNotFoundException('No tiene acceso para acceder al sistema');
        $user = new User($identifier,'',['ROLE_JERARQUICO','ROLE_ADMIN']);

        return $user;
    }



    public function supportsClass($class) {
        //echo $class;
        return $class === User::class;
    }

    public function setRequest($r) {
        
    }
}