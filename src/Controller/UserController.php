<?php

namespace App\Controller;

use App\Entity\User;
use App\Form\UserType;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Annotation\Route;

use BienesBundle\Entity\Rol;
use Sensio\Bundle\FrameworkExtraBundle\Configuration\Method;
use Symfony\Component\Security\Core\Encoder\EncoderFactoryInterface;
use Sensio\Bundle\FrameworkExtraBundle\Configuration\Security;
use Sensio\Bundle\FrameworkExtraBundle\Configuration\IsGranted;

#[Route('/user')]
class UserController extends AbstractController
{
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

    /**
    * @IsGranted("ROLE_ADMIN")
    */

    #[Route('/new', name: 'app_user_new', methods: ['GET', 'POST'])]
    public function new(Request $request, EntityManagerInterface $entityManager,EncoderFactoryInterface $encoderFactory): Response
    {
        $user = new User();
        $form = $this->createForm(UserType::class, $user);
        $form->handleRequest($request);

        try {

        if ($form->isSubmitted() && $form->isValid()) {
             // Obtengo el encoder que utiliza para hashear la contraseña
             
             $encoder = $encoderFactory->getEncoder(User::class);
             // aplico el hash a la contraseña
             $passwordEncode = $encoder->encodePassword($user->getPassword(),'');
             // guardo la contraseña hash en la db
             $user->setPassword($passwordEncode);
  
            $entityManager->persist($user);
            $entityManager->flush();
            $this->addFlash('mensaje_success','El usuario se creo correctamente!');


            return $this->redirectToRoute('app_user_index', [], Response::HTTP_SEE_OTHER);
        } 
        } catch (\Doctrine\DBAL\Exception\UniqueConstraintViolationException $e) {
            $this->addFlash('mensaje_notice','Ya existe un usuario registrado con el mismo nombre');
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

    #[Route('/{id}/edit', name: 'app_user_edit', methods: ['GET', 'POST'])]
    public function edit(Request $request, User $user, EntityManagerInterface $entityManager,EncoderFactoryInterface $encoderFactory): Response
    {
        $originalPassword = $user->getPassword();
        $form = $this->createForm(UserType::class, $user);
        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
            
            if ($user->getPassword()) {
                $encoder = $encoderFactory->getEncoder(User::class);
                $passwordEncode = $encoder->encodePassword($user->getPassword(),'');
                $user->setPassword($passwordEncode);
            } else $user->setPassword($originalPassword);

            $this->getDoctrine()->getManager()->flush();

            return $this->redirectToRoute('user_index');
        



            return $this->redirectToRoute('app_user_index', [], Response::HTTP_SEE_OTHER);
        }

        return $this->renderForm('user/edit.html.twig', [
            'user' => $user,
            'form' => $form,
        ]);
    }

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
