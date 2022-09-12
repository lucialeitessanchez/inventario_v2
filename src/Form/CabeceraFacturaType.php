<?php

namespace App\Form;

use App\Entity\CabeceraFactura;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;

class CabeceraFacturaType extends AbstractType
{
    public function buildForm(FormBuilderInterface $builder, array $options): void
    {
        $builder
            ->add('nroFactura')
            ->add('fechaFactura')
            ->add('importeTotal')
            ->add('observacion')
            ->add('usuarioAlta')
            ->add('fechaAlta')
            ->add('fechaBaja')
            ->add('proveedorIdProveedor')
        ;
    }

    public function configureOptions(OptionsResolver $resolver): void
    {
        $resolver->setDefaults([
            'data_class' => CabeceraFactura::class,
        ]);
    }
}
