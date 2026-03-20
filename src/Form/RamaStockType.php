<?php
namespace App\Form;

use App\Entity\Responsable;
use Symfony\Bridge\Doctrine\Form\Type\EntityType;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\Form\Extension\Core\Type\TextType;
use Symfony\Component\Form\Extension\Core\Type\IntegerType;
use Symfony\Component\Form\Extension\Core\Type\ChoiceType;
use Symfony\Component\Form\Extension\Core\Type\DateType;
use Symfony\Component\Form\Extension\Core\Type\SubmitType;

class RamaStockType extends AbstractType
{
    public function buildForm(FormBuilderInterface $builder, array $options)
    {
        $builder
            ->add('rama', TextType::class, [
                'label' => 'Nombre del nuevo Item'
            ])

            ->add('unidadMedida', TextType::class, [
                'label' => 'Unidad de medida'
            ])

            ->add('subClasificacion', ChoiceType::class, [
                'label' => 'Tipo de bien',
                'choices' => [
                    'Consumible' => 'Consumible',
                    'Insumo Informático' => 'Insumo informatico'
                ]
            ])
            
            ->add('fechaStock', DateType::class, [
                'widget' => 'single_text',
                'attr' => [
                    'class' => 'datepicker', // Agrega la clase 'datepicker'
                ],
            ])
            ->add('stockAdministrativo', IntegerType::class)

            ->add('stockFisico', IntegerType::class)

            ->add('stockMinimo', IntegerType::class)
            
            ->add('responsable', EntityType::class, [
                'class' => Responsable::class,
                'choice_label' => 'nombre', // el campo que se mostrará
                'placeholder' => 'Seleccione responsable',
                'label' => 'Responsable'
            ]);

    }
}