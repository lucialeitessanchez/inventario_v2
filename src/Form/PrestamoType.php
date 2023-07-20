<?php

namespace App\Form;

use App\Entity\Tipo;
use App\Entity\Rama;
use App\Entity\Bien;
use App\Entity\Prestamo;
use App\Entity\Responsable;
use App\Entity\Oficina;
use App\Entity\Proveedor;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;
use Symfony\Component\Form\Extension\Core\Type\DateType;
use Symfony\Component\Form\FormEvent;
use Symfony\Component\Form\FormInterface;
use Symfony\Component\Form\FormEvents;
use Symfony\Bridge\Doctrine\Form\Type\EntityType;
use Symfony\Component\Form\Extension\Core\Type\SubmitType;
use Symfony\Component\Form\Extension\Core\Type\TextType;
use Symfony\Component\Form\Extension\Core\Type\ButtonType;
use Doctrine\ORM\EntityManagerInterface;
use Doctrine\ORM\EntityRepository;

class PrestamoType extends AbstractType {

    public function buildForm(FormBuilderInterface $builder, array $options): void {
        $builder
                ->add('fechaPrestamo', DateType::class, [
                    'label' => 'Fecha de Préstamo',
                    'widget' => 'single_text',
                    'html5' => true,
                    'mapped' => true
                ])
                ->add('fechaEstimadaDevolucion', DateType::class, [
                    'label' => 'Fecha de Devolucion',
                    'widget' => 'single_text',
                    'html5' => true,
                    'mapped' => true
                ])
                ->add('condicionBiPrestado', TextType::class, [
                    'label' => 'Condición del BI al ser prestado',
                    'required' => true,
                ])
                ->add('idResponsable', EntityType::class, array(
                    'required' => true,
                    'label' => 'Responsable',
                    'placeholder' => 'Seleccionar Responsable',
                    'class' => Responsable::class,
                    'mapped' => false,
                    'query_builder' => function (EntityRepository $er) {
                        return $er->createQueryBuilder('r')
                        ->where('r.fechaBaja is null')
                        ->orderBy('r.nombre', 'ASC');
                    }
                ))
                ->add('idOficina', EntityType::class, array(
                    'required' => true,
                    'label' => 'Oficina',
                    'placeholder' => 'Seleccionar Oficina',
                    'mapped' => false,
                    'class' => Oficina::class,
                    'query_builder' => function (EntityRepository $er) {
                        return $er->createQueryBuilder('o')
                        ->where('o.fechaBaja is null')
                        ->orderBy('o.nombreOficina', 'ASC');
                    }
                ))
                ->add('apenomQuienEntrego', TextType::class, [
                    'label' => 'Apellido y Nombre quien entrega',
                    'required' => true,
                ])
                ->add('apenomReceptorFirmante', TextType::class, [
                    'label' => 'Apellido y Nombre quien recibe',
                    'required' => false,
                ])
                ->add('observacion', TextType::class, [
                    'label' => 'Observación préstamo',
                    'required' => false,
                ])
                ->add('buscar', ButtonType::class, ['label' => 'Buscar'])
                ->add('agregar', ButtonType::class, ['label' => 'Agregar'])
                ->add('idResponsableFunc', EntityType::class, array(
                    'required' => true,
                    'label' => 'Superior Responsable',
                    'placeholder' => 'Seleccionar Responsable',
                    'mapped' => false,
                    'class' => Responsable::class,
                    'query_builder' => function (EntityRepository $er) {
                        return $er->createQueryBuilder('r')
                        ->where('r.areaIdArea!=0 and r.fechaBaja is null')
                        ->orderBy('r.nombre', 'ASC');
                    }
                ))
        ;
    }

    public function configureOptions(OptionsResolver $resolver): void {
        $resolver->setDefaults([
            'data_class' => Prestamo::class,
        ]);
    }

}
