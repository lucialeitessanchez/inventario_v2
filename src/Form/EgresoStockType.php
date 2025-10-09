<?php

namespace App\Form;

use App\Entity\EgresoStock;
use App\Entity\Rama;
use Doctrine\ORM\EntityRepository;
use Symfony\Bridge\Doctrine\Form\Type\EntityType;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\Extension\Core\Type\ChoiceType;
use Symfony\Component\Form\Extension\Core\Type\DateType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\Form\FormEvent;
use Symfony\Component\OptionsResolver\OptionsResolver;

class EgresoStockType extends AbstractType
{
    public function buildForm(FormBuilderInterface $builder, array $options): void
    {
        $builder
        ->add('fechaEgreso', DateType::class, [
            'widget' => 'single_text',
            'attr' => [
                'class' => 'datepicker', // Agrega la clase 'datepicker'
            ],])
            ->add('motivo', ChoiceType::class, [
                'choices' => [
                    'Entrega' => 'Entrega',
                    'Vencido' => 'Vencido',
                    'Roto' => 'Roto',
                    'Otro' => 'Otro',
                ],
                'placeholder' => 'Seleccione un motivo',
                'required' => true,
                'attr' => ['class' => 'form-select'],
            ])
            ->add('cantidadEgreso')
            ->add('observacion')
            ->add('fechaAlta', DateType::class, [
                'widget' => 'single_text',
                'attr' => [
                    'class' => 'datepicker', // Agrega la clase 'datepicker'
                ],])
            ->add('usuarioAlta')
            ->add('fechaBaja', DateType::class, [
                'widget' => 'single_text',
                'required'=> false,
                'attr' => [
                    'class' => 'datepicker', // Agrega la clase 'datepicker'
                ],])
            ->add('ramaIdRama', EntityType::class, [
                'class' => Rama::class,
                'placeholder' => 'Seleccione una rama', // se fija si la rama es del tipo referenciado a stock consumible o insumo informatico 
                'query_builder' => function (EntityRepository $er) {
                    return $er->createQueryBuilder('r')
                        ->where('r.subClasificacion IS NOT NULL');
                },
            ])
            ->add('responsableIdResponsable')
        ;
    }

    public function configureOptions(OptionsResolver $resolver): void
    {
        $resolver->setDefaults([
            'data_class' => EgresoStock::class,
        ]);
    }
    public function onPreSubmit(FormEvent $event): void
    {
        $form = $event->getForm();
        $data = $event->getData();

        // Verifica si la rama está definida
        if (isset($data['ramaIdRama']) && $data['ramaIdRama']) {
            
        }
    }
}
