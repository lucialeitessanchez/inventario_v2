<?php

namespace App\Form;

use App\Entity\CabeceraFactura;
use App\Entity\Proveedor;
use Symfony\Bridge\Doctrine\Form\Type\EntityType;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;
use Doctrine\ORM\EntityManagerInterface;
use Doctrine\ORM\EntityRepository;
use Symfony\Component\Form\Extension\Core\Type\DateType;

class CabeceraFacturaType extends AbstractType {

    public function buildForm(FormBuilderInterface $builder, array $options): void {
        $builder
                ->add('nroFactura')
                ->add('fechaFactura', DateType::class, [
                    'label' => 'Fecha de emision factura'
                    , 'widget' => 'single_text'
                    , 'html5' => true
                ])
                ->add('importeTotal')
                ->add('observacion')
                // ->add('proveedorIdProveedor')
                ->add('proveedorIdProveedor', EntityType::class, array(
                    'required' => true,
                    'label' => 'Proveedor',
                    'placeholder' => 'Seleccionar Proveedor',
                    'class' => Proveedor::class,
                    'query_builder' => function (EntityRepository $er) {
                        return $er->createQueryBuilder('u')
                        ->where('u.fechaBaja is null')
                        ->orderBy('u.nombre', 'ASC');
                    }
                ))
        ;
    }

    public function configureOptions(OptionsResolver $resolver): void {
        $resolver->setDefaults([
            'data_class' => CabeceraFactura::class,
        ]);
    }

}
