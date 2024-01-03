<?php

namespace App\Form;

use App\Entity\IngresoStock;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\Extension\Core\Type\DateType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;

class IngresoStockType extends AbstractType
{
    public function buildForm(FormBuilderInterface $builder, array $options): void
    {
        $builder
            ->add('fechaIngreso', DateType::class, [
                'widget' => 'single_text',
                'attr' => [
                    'class' => 'datepicker', // Agrega la clase 'datepicker'
                ],])
            ->add('cantidadIngreso')
            ->add('observacion')
            ->add('fechaAlta', DateType::class, [
                'widget' => 'single_text',
                'attr' => [
                    'class' => 'datepicker', // Agrega la clase 'datepicker'
                ],])
            ->add('usuarioAlta')
            ->add('fechaBaja')
            ->add('ramaIdRama')
            ->add('responsableIdResponsable')
        ;
    }

    public function configureOptions(OptionsResolver $resolver): void
    {
        $resolver->setDefaults([
            'data_class' => IngresoStock::class,
        ]);
    }
}
