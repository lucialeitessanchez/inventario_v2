# -----------------------CREAR proyecto ---------------------------------------

composer create-project symfony/skeleton:"^5.4" my_project_directory
cd my_project_directory
composer require webapp

#-----------------UNA VEZ CREADA LA BASE SE importan LAS ENTIDADES ------------------------------
 **_ si tengo enum en las entidades _**
 
 en config/packages/doctrine.yaml
 
 mapping_types:
                    enum: string
                    set: string
                    varbinary: string
                    tinyblob: text 

>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

php+version+ bin/console doctrine:mapping:import "App\Entity" annotation --path=src/Entity


# -------------------- generar getter/setter --------------------------------------
 php+version+ bin/console make:entity --regenerate App



** Object of class App\Entity\Cliente could not be converted to string ** **_ si me sale ese error, en la entidad que me pide, coloco el atributo que quiero mostrar, Ej proveedor el nombre _**
   public function __toString() {
        return strval($this->getNombre()); }


*** en el form para que me ordene alfabeticamente los proveedores ***
->add('proveedorIdProveedor', EntityType::class, array(
                'required' => true,
                'placeholder' => 'Seleccionar Proveedor',
                'class' => Proveedor::class,
                'query_builder' => function (EntityRepository $er) {
                    return $er->createQueryBuilder('u')
                        ->orderBy('u.nombre', 'ASC');}
            
            ))



traigo el tipo 
->add('tipo', EntityType::class,[
            'class' => Tipo::class, 
                'label' => 'Tipo',
                'choice_label' => 'nombreTipo',
                'mapped' => false
                ])








# -------------CREAR CRUD--------
php bin/console make:crud

te pide el nombre de la clase al que le queremos 
te hace elegir el nombre para el controller


# -----------Instalacion para uso de javascript ----
composer require symfony/webpack-encore-bundle

npm install


npm run dev **_( cuando cambio y quiero que actualice manualmente)_** 

**_( o : )_** 

npm run watch **_(va actualizando constantemente)_**
