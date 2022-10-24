<?php

namespace App\Form;

use App\Entity\Rama;
use App\Entity\Bien;
use App\Entity\Proveedor;
use App\Entity\Tipo;
use App\Entity\CabeceraFactura;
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

class BienShowType extends AbstractType {

    public function buildForm(FormBuilderInterface $builder, array $options): void {
        $builder
                /*->add('fechaAdquisicion', DateType::class, [
                    'label' => 'Fecha de Adquisición',
                    'widget' => 'single_text',
                    'html5' => true,
                    'mapped' => false
                ])*/
               // ->add('nroSerie')
                //->add('nroSari')
                //->add('nroImei')
                //->add('marca')
                //->add('modelo')
                //->add('color')
                //->add('descripcionObservacion')
                ->add('fechaLicitacion', DateType::class, [
                    'label' => 'Fecha de Licitación',
                    'widget' => 'single_text',
                    'html5' => true,
                    'required' => false,
                    'mapped' => false
                ])
                ->add('nroLicitacion')
                ->add('expteLicitacion')
                ->add('nroResolucionComlicitacion')
                ->add('fechaGestionDirecta', DateType::class, [
                    'label' => 'Fecha de Gestión',
                    'widget' => 'single_text',
                    'html5' => true,
                    'required' => false,
                    'mapped' => false
                ])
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
                //->add('cabeceraFacturaIdCabeceraFactura')
                ->add('cabeceraFacturaIdCabeceraFactura', EntityType::class, array(
                    'class' => CabeceraFactura::class,
                    'choice_label' => 'nroFactura',
                    'placeholder' => 'SELECCIONE UN PROVEEDOR',
                    'label' => 'Nro Factura',
                ))
                ->add('proveedorIdProveedor', EntityType::class, array(
                    'required' => true,
                    'placeholder' => 'Seleccionar Proveedor',
                    'class' => Proveedor::class,
                    'query_builder' => function (EntityRepository $er) {
                        return $er->createQueryBuilder('u')
                        ->orderBy('u.nombre', 'ASC');
                    }
                ))
                ->add('tipo', EntityType::class, [
                    'class' => Tipo::class,
                    'label' => 'Tipo',
                    'placeholder' => 'Seleccionar Tipo',
                    'choice_label' => 'nombreTipo',
                    'mapped' => false,
                    'query_builder' => function (EntityRepository $er) {
                        return $er->createQueryBuilder('u')
                        ->orderBy('u.nombreTipo', 'ASC');
                    }
                ])
                ->add('ramaIdRama', EntityType::class, array(
                    'required' => true,
                    'placeholder' => 'Seleccionar Tipo primero',
                    'class' => Rama::class,
                    'query_builder' => function (EntityRepository $er) {
                        return $er->createQueryBuilder('u')
                        ->orderBy('u.rama', 'ASC');
                    }))
                ->add('tipoAdquisicionIdtipoAdquisicion');

        //    $builder->setMethod('GET');
        //   $builder->addEventListener(FormEvents::PRE_SET_DATA, [$this, 'onPreSetData']);
        //   $builder->addEventListener(FormEvents::PRE_SUBMIT, [$this, 'onPreSubmit']);
    }

    public function configureOptions(OptionsResolver $resolver): void {
        $resolver->setDefaults([
            'data_class' => Bien::class,
        ]);
    }

    protected function addElements(FormInterface $form, Proveedor $proveedor = null) {
        //logica de proveedor y factura
        $form->add('proveedorIdProveedor', EntityType::class, array(
            'required' => true,
            'data' => $proveedor,
            'placeholder' => 'Seleccionar Proveedor',
            'class' => Proveedor::class,
            'query_builder' => function (EntityRepository $er) {
                return $er->createQueryBuilder('u')
                        ->orderBy('u.nombre', 'ASC');
            }
        ));

        $facturas = array();

        if ($proveedor) {
            // Obtener ramas del tipo si hay un tipo seleccionada
            $repoFactura = $this->em->getRepository(CabeceraFactura::class);

            $facturas = $repoFactura->createQueryBuilder("q")
                    ->where("q.proveedor = :idproveedor")
                    ->setParameter("idproveedor", $proveedor->getIdProveedor())
                    ->getQuery()
                    ->getResult();
        }

        // Agregue el campo rama con los datos adecuados
        $form->add('cabeceraFacturaIdCabeceraFactura', EntityType::class, array(
            'required' => true,
            'placeholder' => 'Seleccione proveedor primero ...',
            'class' => CabeceraFactura::class,
            'choices' => $facturas
        ));
    }

    /*  function onPreSubmit(FormEvent $event) {
      $form = $event->getForm();
      $data = $event->getData();

      $prov = $this->em->getRepository(Proveedor::class)->find($data['proveedor']);

      $this->addElements($form, $prov);
      }
     */
    /* function onPreSetData(FormEvent $event) {
      $bien = $event->getData();
      $form = $event->getForm();

      // Cuando creas una nueva persona, la ciudad siempre está vacía

      $proveedor = $bien->getProveedorIdProveedor() ? $bien->getProveedorIdProveedor() : null;
      $this->addElements($form, $proveedor);
      } */
}
