<?php

namespace App\Form;

use App\Entity\Reparador;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;
use Symfony\Component\Form\Extension\Core\Type\TextType;
use Symfony\Component\Form\Extension\Core\Type\DateType;

class ReparadorType extends AbstractType {

    public function buildForm(FormBuilderInterface $builder, array $options): void {
        $builder
                ->add('reparador')
                ->add('contactoReparador', TextType::class, [
                    'required' => true,
                ])
                ->add('domicilioReparador', TextType::class, [
                    'required' => true,
                ])
                ->add('telefonoReparador')
                ->add('emailReparador')

        ;
    }

    public function configureOptions(OptionsResolver $resolver): void {
        $resolver->setDefaults([
            'data_class' => Reparador::class,
        ]);
    }

}
