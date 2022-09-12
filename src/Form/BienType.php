<?php

namespace App\Form;


use App\Entity\Rama;
use App\Entity\Bien;
use App\Entity\Proveedor;
use App\Entity\Tipo;
use Symfony\Component\Form\AbstractType;
use Symfony\Component\Form\FormBuilderInterface;
use Symfony\Component\OptionsResolver\OptionsResolver;

use Symfony\Component\Form\Extension\Core\Type\DateType;

use Symfony\Component\Form\FormEvent;
use Symfony\Component\Form\FormInterface;
use Symfony\Component\Form\FormEvents;
use Symfony\Bridge\Doctrine\Form\Type\EntityType;
use Doctrine\ORM\EntityManagerInterface;
use Doctrine\ORM\EntityRepository;
use Symfony\Component\Form\Extension\Core\Type\TextType;
use App\Repository\TipoRepository;


class BienType extends AbstractType
{


    public function buildForm(FormBuilderInterface $builder, array $options): void
    {
        $builder
        ->add('fechaAdquisicion',DateType::class, [
            'label' => 'Fecha de Adquisición',
            'widget' => 'single_text',
            'html5' => true,
            'mapped' => false
            ])
            ->add('nroSerie')
            ->add('nroSari')
            ->add('nroImei')
            ->add('marca')
            ->add('modelo')
            ->add('color')
            ->add('descripcionObservacion')
            ->add('nroLicitacion')
            ->add('expteLicitacion')
            ->add('nroResolucionComlicitacion')
            ->add('nroGestionDirecta')
            ->add('expteGestionDirecta')
            ->add('nroResolucionCompdirecta') //nro resolucion
            ->add('observacion')
       //     ->add('user')
           /*  ->add('fechaAlta',DateType::class, [
                'label' => 'Fecha de Alta',
                'widget' => 'single_text',
                'html5' => true
            ]) */
          //  ->add('ultimoIdMovimiento')
            ->add('cabeceraFacturaIdCabeceraFactura')
            ->add('proveedorIdProveedor', EntityType::class, array(
                'required' => true,
                'placeholder' => 'Seleccionar Proveedor',
                'class' => Proveedor::class,
                'query_builder' => function (EntityRepository $er) {
                    return $er->createQueryBuilder('u')
                        ->orderBy('u.nombre', 'ASC');}
            
            ))
            ->add('tipo', EntityType::class,[
            'class' => Tipo::class, 
                'label' => 'Tipo',
                'placeholder' => 'Seleccionar Tipo',
                'choice_label' => 'nombreTipo',
                'mapped' => false,
                'query_builder' => function (EntityRepository $er) {
                    return $er->createQueryBuilder('u')
                        ->orderBy('u.nombreTipo', 'ASC');}
                ])
            ->add('ramaIdRama',  EntityType::class, array(
                'required' => true,
                'placeholder' => 'Seleccionar Tipo primero',
                'class' => Rama::class,
                'query_builder' => function (EntityRepository $er) {
                    return $er->createQueryBuilder('u')
                        ->orderBy('u.rama', 'ASC');}))
            ->add('tipoAdquisicionIdtipoAdquisicion');
    

    //    $builder->setMethod('GET');

      //  $builder->addEventListener(FormEvents::PRE_SET_DATA,[$this, 'onPreSetData']);
        //$builder->addEventListener(FormEvents::PRE_SUBMIT,[$this, 'onPreSubmit']);

      
    }



    public function configureOptions(OptionsResolver $resolver): void
    {
        $resolver->setDefaults([
            'data_class' => Bien::class,
        ]);
    }
    
    
    

}
