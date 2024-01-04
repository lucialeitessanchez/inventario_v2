<?php

namespace App\Form;

use App\Entity\IngresoStock;
use App\Entity\Rama;
use Doctrine\ORM\EntityRepository;
use Symfony\Bridge\Doctrine\Form\Type\EntityType;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\Extension\Core\Type\DateType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\Form\FormEvent;
use Symfony\Component\Form\FormEvents;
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
            ->add('responsableIdResponsable')
            ->add('ramaIdRama', EntityType::class, [
                'class' => Rama::class,
                'placeholder' => 'Seleccione una rama', // se fija si la rama es del tipo referenciado a stock consumible o insumo informatico 
                'query_builder' => function (EntityRepository $er) {
                    return $er->createQueryBuilder('r')
                        ->where('r.subClasificacion IS NOT NULL');
                },
            ])
            ->addEventListener(FormEvents::PRE_SUBMIT, [$this, 'onPreSubmit']);
    }

    public function onPreSubmit(FormEvent $event): void
    {
        $form = $event->getForm();
        $data = $event->getData();

        // Verifica si la rama está definida y realiza cualquier lógica necesaria
        if (isset($data['ramaIdRama']) && $data['ramaIdRama']) {
            
        }
    }
}
