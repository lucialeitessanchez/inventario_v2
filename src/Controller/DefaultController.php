<?php

namespace App\Controller;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\Routing\Annotation\Route;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Sensio\Bundle\FrameworkExtraBundle\Configuration\IsGranted;
/**
     * @IsGranted("ROLE_CONSULTA")
     *
     * 
     *
     */
#[Route(path: '/' )]
class DefaultController extends AbstractController {
 #[Route('/', name: 'app_index', methods: ['GET'])]
    public function index(EntityManagerInterface $entityManager): Response
    {
      $usuario = $this->getUser();
        //$biens = $entityManager
          //  ->getRepository(Bien::class)
          //  ->findAll();

        return $this->render('index.html.twig',array('' => $usuario));
    }


    
  

}
