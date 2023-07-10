<?php

namespace App\Form;

use App\Entity\User;
use App\Entity\Rol;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\Extension\Core\Type\PasswordType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;
use Symfony\Bridge\Doctrine\Form\Type\EntityType;

class UserType extends AbstractType
{
    public function buildForm(FormBuilderInterface $builder, array $options): void
    {
        $builder
            ->add('username')
            ->add('password', PasswordType::class, [
                'required' => true, // Hacer el campo opcional
            ])
            ->add('email')
            ->add('isActive')
            ->add('oficinaIdOficina')
            ->add('roles', EntityType::class, [
                'class'     => Rol::class,
                'choice_label'=>'idRol',
                'expanded'  => true,
                'multiple'  => true,
                'required' => true
            ]
            );
            
        ;
    }

    public function configureOptions(OptionsResolver $resolver): void
    {
        $resolver->setDefaults([
            'data_class' => User::class,
        ]);
    }
}
