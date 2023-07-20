<?php

namespace App\Form;

use App\Entity\Proveedor;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;
use Symfony\Component\Form\Extension\Core\Type\ChoiceType;
use Symfony\Component\Form\Extension\Core\Type\DateType;

class ProveedorType extends AbstractType {

    public function buildForm(FormBuilderInterface $builder, array $options): void {
        $builder
                ->add('nombre')
                ->add('cuil')
                ->add('direccion')
                ->add('telefono')
                ->add('email')
                ->add('organismo_publico', ChoiceType::class,
                        ['label' => '¿Es un organismo publico?',
                            'choices' => [
                                'Si' => true,
                                'No' => false,
                            ],
                        ])
                ->add('localidad')
                ->add('fechaBaja', DateType::class, [
                    'label' => 'Fecha Baja',
                    'widget' => 'single_text',
                    'html5' => true,
                    'mapped' => true,
                   'required'=>false
                ]) 
        ;
    }

    public function configureOptions(OptionsResolver $resolver): void {
        $resolver->setDefaults([
            'data_class' => Proveedor::class,
        ]);
    }

}
