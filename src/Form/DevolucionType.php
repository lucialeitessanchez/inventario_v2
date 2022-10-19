<?php

namespace App\Form;

use App\Entity\Tipo;
use App\Entity\Rama;
use App\Entity\Bien;
use App\Entity\Prestamo;
use App\Entity\Devolucion;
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

class DevolucionType extends AbstractType {

    public function buildForm(FormBuilderInterface $builder, array $options): void {
        $builder
                ->add('idPrestamo', EntityType::class, array(
                    'required' => true,
                    'label' => 'Comprobante de Préstamo',
                    'placeholder' => 'Comprobante de Préstamo',
                    'class' => Prestamo::class,
                    'query_builder' => function (EntityRepository $er) {
                        return $er->createQueryBuilder('p')
                        ->orderBy('p.idPrestamo', 'ASC');
                    },
                    'mapped' => false
                ))
                ->add('fechaDevolucion', DateType::class, [
                    'label' => 'Fecha de Devolución',
                    'widget' => 'single_text',
                    'html5' => true,
                    'mapped' => true
                ])
                ->add('condicionBiDevuelto', TextType::class, [
                    'label' => 'Condición del BI al ser devuelto',
                    'required' => true,
                ])
                ->add('idResponsable', EntityType::class, array(
                    'required' => true,
                    'label' => 'Responsable',
                    'placeholder' => 'Seleccionar Responsable',
                    'class' => Responsable::class,
                    'mapped' => false
                ))
                ->add('idOficina', EntityType::class, array(
                    'required' => true,
                    'label' => 'Oficina',
                    'placeholder' => 'Seleccionar Oficina',
                    'mapped' => false,
                    'class' => Oficina::class,
                    'query_builder' => function (EntityRepository $er) {
                        return $er->createQueryBuilder('o')
                        ->orderBy('o.nombreOficina', 'ASC');
                    }
                ))
                ->add('apenomQuienDevuelve', TextType::class, [
                    'label' => 'Apellido y Nombre quien devuelve',
                    'required' => true,
                ])
                ->add('apenomReceptorFirmante', TextType::class, [
                    'label' => 'Apellido y Nombre quien recibe',
                    'required' => false,
                ])
                ->add('observacion', TextType::class, [
                    'label' => 'Observación devolución',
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
                        ->where('r.areaIdArea!=0')
                        ->orderBy('r.nombre', 'ASC');
                    }
                ))
        ;
    }

    public function configureOptions(OptionsResolver $resolver): void {
        $resolver->setDefaults([
            'data_class' => Devolucion::class,
        ]);
    }

}
