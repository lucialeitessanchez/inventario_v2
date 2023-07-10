<?php

namespace App\Controller;

use App\Entity\User;
use App\Security\User as UserSecurity;
use App\Form\UserType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;
use Symfony\Component\PasswordHasher\Hasher\UserPasswordHasherInterface;


use Doctrine\ORM\EntityManager;
use PHPUnit\Util\Json;
use Sensio\Bundle\FrameworkExtraBundle\Configuration\Method;
use Symfony\Component\Security\Core\Encoder\EncoderFactoryInterface;
use Sensio\Bundle\FrameworkExtraBundle\Configuration\Security;
use Symfony\Component\Security\Core\Encoder\UserPasswordEncoderInterface;
use Sensio\Bundle\FrameworkExtraBundle\Configuration\IsGranted;
use Symfony\Component\HttpFoundation\JsonResponse;

#[Route('/user')]
class UserController extends AbstractController
{

     /**
     * cambia el estado de los users seleccionados
     * 
     * @param Request $request Solicitud
     * @param EntityManagerInterface $entityManager Entity Manager
     * @return Response Objeto JsonResponse
     */
    #[Route('/script', name: 'app_scrip_user', methods: ['POST'])]
    public function script(Request $request, EntityManagerInterface $entityManager): JsonResponse
    {
    // Obtener los datos enviados en el cuerpo de la solicitud POST
    $data = json_decode($request->getContent(), true);

    // Obtener los IDs de usuario seleccionados
    $userIds = $data['user_ids'];

    // Realizar alguna operación con los IDs de usuario seleccionados, por ejemplo:
    $users = $entityManager->getRepository(User::class)->findBy(['id' => $userIds]);

    foreach ($users as $user) {
        // Cambia el estado de el user:
        $user->setIsActive(false);
    }

    $entityManager->flush();

    // Devolver una respuesta JSON al cliente
    return new JsonResponse([
        'message' => 'El estado de los usuarios seleccionados ha sido cambiado',
        'user_ids' => $userIds,
    ]);
}

    private $passwordEncoder;
    /**
    * @IsGranted("ROLE_ADMIN")
    */
    #[Route('/', name: 'app_user_index', methods: ['GET'])]
    public function index(EntityManagerInterface $entityManager): Response
    {
        $users = $entityManager
            ->getRepository(User::class)
            ->findAll();

        return $this->render('user/index.html.twig', [
            'users' => $users,
        ]);
    }
   
   
	public function __construct(UserPasswordEncoderInterface $passwordEncoder)
	{
		$this->passwordEncoder = $passwordEncoder;
	}

    /**
    * @IsGranted("ROLE_ADMIN")
    */
    #[Route('/new', name: 'app_user_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager,UserPasswordHasherInterface $passwordHasher): Response
    {
        $user = new User();
        

        $form = $this->createForm(UserType::class, $user);
        $form->handleRequest($request); //determino si el formulario fue enviado
    
        
        if ($form->isSubmitted() && $form->isValid()) {
            $entityManager = $this->getDoctrine()->getManager();

            $hashedPassword = $passwordHasher->hashPassword(
                $this->getUser(),
                $user->getPassword()
            );
            $user->setPassword($hashedPassword);
                
        /*  // hash the password (based on the security.yaml config for the $user class)
        $hashedPassword = $passwordHasher->hashPassword(
            $user,
            $plaintextPassword
        );
        $user->setPassword($hashedPassword);
        eso no se como ponerlo VERO
        */       
            $entityManager->persist($user);
            $entityManager->flush();
            $this->addFlash('exito','Se ha registrado exitosamente');
            return $this->redirectToRoute('app_user_index', [], Response::HTTP_SEE_OTHER);
        } 


        return $this->renderForm('user/new.html.twig', [
            'user' => $user,
            'form' => $form,
        ]);
    }

    #[Route('/{id}', name: 'app_user_show', methods: ['GET'])]
    public function show(User $user): Response
    {
        return $this->render('user/show.html.twig', [
            'user' => $user,
        ]);
    }

   
    #[Route('{id}/perfil', name: 'app_user_perfil', methods: ['GET'])]
    public function perfil(User $user): Response
    {
        return $this->render('user/perfil.html.twig', [
            'user' => $user,
        ]);
    }

  
     /**
     * Displays a form to edit an existing user entity.
     */
    #[Route('/{id}/edit', name: 'app_user_edit', methods: ['GET', 'POST'])]
    public function edit(Request $request, User $user, EntityManagerInterface $entityManager, UserPasswordHasherInterface $passwordHasher): Response
    {
        $originalPassword = $user->getPassword();
        $form = $this->createForm(UserType::class, $user);
    
        $form->handleRequest($request);
    
        if ($form->isSubmitted() && $form->isValid()) {
            $newPassword = $request->request->get('newPassword');
    
            if ($newPassword) {
                $hashedPassword = $passwordHasher->hashPassword(
                    $this->getUser(),
                    $newPassword
                );
                $user->setPassword($hashedPassword);
            } else {
                // Si no se proporciona una nueva contraseña, se conserva la contraseña original
                $user->setPassword($originalPassword);
            }
    
            $entityManager->persist($user);
            $entityManager->flush();
    
            return $this->redirectToRoute('app_logout', [], Response::HTTP_SEE_OTHER);
        }
    
        return $this->render('user/edit.html.twig', [
            'user' => $user,
            'form' => $form->createView(),
        ]);
    }


    /**
    * @IsGranted("ROLE_ADMIN")
    */
    #[Route('/{id}', name: 'app_user_delete', methods: ['POST'])]
    public function delete(Request $request, User $user, EntityManagerInterface $entityManager): Response
    {
        if ($this->isCsrfTokenValid('delete'.$user->getId(), $request->request->get('_token'))) {
            $entityManager->remove($user);
            $entityManager->flush();
        }

        return $this->redirectToRoute('app_user_index', [], Response::HTTP_SEE_OTHER);
    }
}
