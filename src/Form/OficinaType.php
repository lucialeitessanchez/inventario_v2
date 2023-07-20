<?php

namespace App\Form;

use App\Entity\Oficina;
use App\Entity\Ubicacion;
use App\Entity\Area;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;
use Symfony\Component\Form\Extension\Core\Type\DateType;
use Symfony\Bridge\Doctrine\Form\Type\EntityType;
use Doctrine\ORM\EntityManagerInterface;
use Doctrine\ORM\EntityRepository;

class OficinaType extends AbstractType {

    public function buildForm(FormBuilderInterface $builder, array $options): void {
        $builder
                ->add('nombreOficina', null, ['label' => 'Nombre Oficina'])
                ->add('areaIdArea', null, ['label' => 'Area'])
                ->add('ubicacionIdUbicacion', null, ['label' => 'Ubicación'])
                ->add('fechaBaja', DateType::class, [
                    'label' => 'Fecha Baja',
                    'widget' => 'single_text',
                    'html5' => true,
                    'mapped' => true,
                    'required' => false
                ])





        ;
    }

    public function configureOptions(OptionsResolver $resolver): void {
        $resolver->setDefaults([
            'data_class' => Oficina::class,
        ]);
    }

}
