<?php

namespace App\Form;

use App\Entity\Rama;
use App\Entity\Responsable;
use App\Entity\Stock;
use Doctrine\ORM\EntityRepository;
use Symfony\Bridge\Doctrine\Form\Type\EntityType;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\CallbackTransformer;
use Symfony\Component\Form\Extension\Core\Type\DateType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\Form\FormEvent;
use Symfony\Component\Form\FormEvents;
use Symfony\Component\OptionsResolver\OptionsResolver;

class StockType extends AbstractType
{
    public function buildForm(FormBuilderInterface $builder, array $options): void
    {
        $builder
            ->add('fechaStock', DateType::class, [
                'widget' => 'single_text',
                'attr' => [
                    'class' => 'datepicker', // Agrega la clase 'datepicker'
                ],])
            ->add('stockAdministrativo')
            ->add('stockFisico')
            ->add('stockMinimo')
            ->add('fechaActualizacion', DateType::class, [
                'widget' => 'single_text',
                'attr' => [
                    'class' => 'datepicker', // Agrega la clase 'datepicker'
                ],])
            ->add('responsableIdResponsable')
            ->add('stockIdStock')
            ->add('user')
            ->add('ramaIdRama', EntityType::class, [
                'class' => Rama::class,
                'placeholder' => 'Seleccione una rama', //se fija si la rama es del tipo referenciado a stock consumible o insumo informatico 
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

        // Verifica si la rama está definida y agrega el filtro solo si es necesario
        if (isset($data['ramaIdRama']) && $data['ramaIdRama']) {
            $form->get('ramaIdRama')->addViewTransformer(new CallbackTransformer(
                function ($originalValue) use ($data) {
                    // Si la rama está definida, devuelve el valor original
                    return $originalValue;
                },
                function ($submittedValue) use ($data) {
                    // Si la rama está definida, devuelve el valor original
                    return $submittedValue;
                }
            ));
        }
    }
}