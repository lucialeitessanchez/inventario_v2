<?php

namespace App\Form;

use App\Entity\Tipo;
use App\Entity\Rama;
use App\Entity\Bien;
use App\Entity\BiDaniado;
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

class BiDaniadoType extends AbstractType {

    public function buildForm(FormBuilderInterface $builder, array $options): void {
        $builder
                ->add('fechaRetiro', DateType::class, [
                    'label' => 'Fecha de Retiro',
                    'widget' => 'single_text',
                    'html5' => true,
                    'mapped' => true
                ])
                ->add('danioDetectado', TextType::class, [
                    'label' => 'Daño detectado',
                    'required' => true,
                ])   
            /*    ->add('idResponsable', EntityType::class, array(
                    'required' => true,
                     'label' => 'Responsable',
                    'placeholder' => 'Seleccionar Responsable',
                    'class' => Responsable::class,
                    'mapped' => false
                ))*/
                
                ->add('apenomResponsableRetiro', TextType::class, [
                    'label' => 'Apellido y Nombre quien entrega',
                    'required' => true,
                ])
                ->add('apenomResponsableEntrega', TextType::class, [
                    'label' => 'Apellido y Nombre quien recibe',
                    'required' => false,
                ])
                ->add('observacion', TextType::class, [
                    'label' => 'Observación',
                    'required' => false,
                ])
                ->add('buscar', ButtonType::class, ['label' => 'Buscar'])
             //   ->add('agregar', ButtonType::class, ['label' => 'Agregar'])

       /*  ->add('idResponsableFunc', EntityType::class, array(
          'required' => true,
          'label' => 'Superior Responsable',
          'placeholder' => 'Seleccionar Responsable',
          'mapped' => false,
          'class' => Responsable::class,
          'query_builder' => function (EntityRepository $er) {
          return $er->createQueryBuilder('r')
          ->where('r.areaIdArea!=0')
          ->orderBy('r.nombre', 'ASC');
          }
          )) */
        ;
    }

    public function configureOptions(OptionsResolver $resolver): void {
        $resolver->setDefaults([
            'data_class' => BiDaniado::class,
        ]);
    }

}
