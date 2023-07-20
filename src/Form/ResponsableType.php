<?php

namespace App\Form;

use App\Entity\Responsable;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;
use Symfony\Component\Form\Extension\Core\Type\DateType;

class ResponsableType extends AbstractType
{
    public function buildForm(FormBuilderInterface $builder, array $options): void
    {
        $builder
            ->add('nombre',null,['label' => 'Apellido y Nombre'])
            ->add('dni')
            ->add('fechaBaja', DateType::class, [
                    'label' => 'Fecha Baja',
                    'widget' => 'single_text',
                    'html5' => true,
                    'mapped' => true,
                    'required' => false
                ])
                ->add('funcionario',null,['label' => '¿Es funcionario?'])
            ->add('cargo')
            ->add('areaIdArea',null,['label' => 'Area'])
            ->add('oficinaIdOficina',null,['label' => 'Oficina'])
            ->add('user_id',null,['label' => 'Usuario asociado'])
        ;
    }

    public function configureOptions(OptionsResolver $resolver): void
    {
        $resolver->setDefaults([
            'data_class' => Responsable::class,
        ]);
    }
}
