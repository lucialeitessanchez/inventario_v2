<?php

namespace App\Form;

use App\Entity\Tipo;
use App\Entity\Rama;
use App\Entity\Bien;
use App\Entity\BiBaja;
use App\Entity\Responsable;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;
use Symfony\Component\Form\Extension\Core\Type\DateType;

use Symfony\Bridge\Doctrine\Form\Type\EntityType;
use Symfony\Component\Form\Extension\Core\Type\SubmitType;
use Symfony\Component\Form\Extension\Core\Type\TextType;
use Symfony\Component\Form\Extension\Core\Type\ButtonType;
use Doctrine\ORM\EntityManagerInterface;
use Doctrine\ORM\EntityRepository;

class BiBajaType extends AbstractType {

    public function buildForm(FormBuilderInterface $builder, array $options): void {
        $builder
                ->add('fechaBaja', DateType::class, [
                    'label' => 'Fecha de Baja',
                    'widget' => 'single_text',
                    'html5' => true,
                    'mapped' => true
                ])
                  
               ->add('idResponsable', EntityType::class, array(
                    'required' => true,
                     'label' => 'Responsable que autoriza la baja',
                    'placeholder' => 'Seleccionar Responsable',
                    'class' => Responsable::class,
                    'mapped' => false
                ))
                
               
                ->add('observacion', TextType::class, [
                    'label' => 'Observación',
                    'required' => false,
                ])
                ->add('buscar', ButtonType::class, ['label' => 'Buscar'])
             //   ->add('agregar', ButtonType::class, ['label' => 'Agregar'])

        ;
    }

    public function configureOptions(OptionsResolver $resolver): void {
        $resolver->setDefaults([
            'data_class' => BiBaja::class,
        ]);
    }

}
