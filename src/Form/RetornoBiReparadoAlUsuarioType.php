<?php

namespace App\Form;

use App\Entity\Tipo;
use App\Entity\Rama;
use App\Entity\Bien;
use App\Entity\Prestamo;
use App\Entity\EnvioReparacion;
use App\Entity\RetornoBiReparado;
use App\Entity\Reparador;
use App\Entity\Oficina;
use App\Entity\Proveedor;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;
use Symfony\Component\Form\Extension\Core\Type\DateType;
use Symfony\Component\Form\FormEvent;
use Symfony\Component\Form\FormInterface;
use Symfony\Component\Form\FormEvents;
use Symfony\Bridge\Doctrine\Form\Type\EntityType;
use Symfony\Component\Form\Extension\Core\Type\SubmitType;
use Symfony\Component\Form\Extension\Core\Type\TextType;
use Symfony\Component\Form\Extension\Core\Type\ButtonType;
use Symfony\Component\Form\Extension\Core\Type\ChoiceType;
use Doctrine\ORM\EntityManagerInterface;
use Doctrine\ORM\EntityRepository;

class RetornoBiReparadoAlUsuarioType extends AbstractType {

    public function buildForm(FormBuilderInterface $builder, array $options): void {
        $builder
                /* ->add('idPrestamo', EntityType::class, array(
                  'required' => true,
                  'label' => 'Comprobante de Préstamo',
                  'placeholder' => 'Comprobante de Préstamo',
                  'class' => Prestamo::class,

                  'query_builder' => function (EntityRepository $er) {
                  return $er->createQueryBuilder('p')
                  ->where('p.fechaBaja is null')
                  ->orderBy('p.idPrestamo', 'ASC');
                  },
                  'mapped' => false
                  )) */
                ->add('fechaRetorno', DateType::class, [
                    'label' => 'Fecha Retorno',
                    'widget' => 'single_text',
                    'html5' => true,
                    'mapped' => true
                ])
         
                /*    ->add('idResponsable', EntityType::class, array(
                  'required' => true,
                  'label' => 'Responsable',
                  'placeholder' => 'Seleccionar Responsable',
                  'class' => Responsable::class,
                  'mapped' => false
                  ))
                  ->add('idOficina', EntityType::class, array(
                  'required' => true,
                  'label' => 'Oficina',
                  'placeholder' => 'Seleccionar Oficina',
                  'mapped' => false,
                  'class' => Oficina::class,
                  'query_builder' => function (EntityRepository $er) {
                  return $er->createQueryBuilder('o')
                  ->orderBy('o.nombreOficina', 'ASC');
                  }
                  )) */
                ->add('apenomResponsableEntrega', TextType::class, [
                    'label' => 'Apellido y Nombre quien retorna el bien',
                    'required' => true,
                ])
                ->add('apenomReceptorFirmante', TextType::class, [
                    'label' => 'Apellido y Nombre quien recepciona el bien',
                    'required' => false,
                ])
                ->add('observacion', TextType::class, [
                    'label' => 'Observación',
                    'required' => false,
                ])
                ->add('buscar', ButtonType::class, ['label' => 'Buscar'])
        //->add('agregar', ButtonType::class, ['label' => 'Agregar'])


        ;
    }

    public function configureOptions(OptionsResolver $resolver): void {
        $resolver->setDefaults([
            'data_class' => RetornoBiReparado::class,
        ]);
    }

}
