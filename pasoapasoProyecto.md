 'query_builder' => function (EntityRepository $er) {
          return $er->createQueryBuilder('r')
          ->where('r.areaIdArea!=0')
          ->orderBy('r.nombre', 'ASC');
          }
          
# -----------------------CREAR proyecto ---------------------------------------

composer create-project symfony/skeleton:"^5.4" my_project_directory
cd my_project_directory
composer require webapp

fijarse de tener en la carpeta public el archivo .htaccess

#-----------------UNA VEZ CREADA LA BASE SE importan LAS ENTIDADES ------------------------------
 **_ si tengo enum en las entidades _**
 
 en config/packages/doctrine.yaml
 debajo de url:
 mapping_types:
                    enum: string
                    set: string
                    varbinary: string
                    tinyblob: text 

>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
# -------------------- mapear entre la base de datos y symfony ------------------------
php+version+ bin/console doctrine:mapping:import "App\Entity" annotation --path=src/Entity
php8.1 bin/console doctrine:mapping:import "App\Entity" annotation --path=src/Entity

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

# ------------- Ejemplo funcion de comunicacion entre js y php

**_ esto en el twig o front o donde vaya el script _**

$('#bien_tipo').change(function(){ //  cuando cambia la seleccion del boton de tipo 
  
   //    $('#bien_tipo').val() aca tengo el id de la seleccion del tipo
let tipo = $('#bien_tipo').val(); //guardo el valor de la seleccion en una variable
var url =  'ramas/tipo/'+tipo;  //que llame a la url con el id que tiene guardado de la seleccion




fetch(url, {
        method: 'GET',
        params: JSON.stringify(tipo), // data can be `string` or {object}! el dato que le paso al php
        headers:{
    'Content-Type': 'application/json'
                }
    })
  .then(response => response.json())
.catch(error => console.error('Error:', error))
.then(response => actualizarRama(response)); // esto me devuelve el cambio de tipo y llamo a la funcion actualizar rama para que cargue las ramas

});


function actualizarRama(ramas) {    //ramas es lo que tengo en response
      $('#bien_ramaIdRama').empty(); //la vacia
      $('#bien_ramaIdRama').append($('<option value="">Seleccione rama</option>'));  //
    //console.log(temas);
   if (typeof ramas !== "undefined") { //verifica que no este indefinido
    ramas.forEach((rama)=>{ //por cada rama
        //console.log(rama.rama); los nombres de cada rama
         $('#bien_ramaIdRama').append($('<option value="' + rama.idRama + '" >' + rama.rama + '</option>')); //agrega cada opcion al select
      
                        });
       
    }

   
                             }

**_ esto en php en el controllador de la entidad _**

 /**
     * devuelve las ramas asociadas al tipo
     * 
     * @param Request $request Solicitud
     * @param EntityManagerInterface $entityManager Entity Manager
     * @param ManagerRegistry $doctrine 
     * 
     * @return Response Objeto JsonResponse
     */
    #[Route('/ramas/tipo/{idTipo}', name: 'app_ramas_de_tipo', methods: ['GET'], requirements:['idTipo'=>'\d+'])] 
    public function ramasTipo(Request $request,$idTipo,EntityManagerInterface $entityManager,ManagerRegistry $doctrine): Response 
    {
     $ramas= $entityManager->getRepository(Rama::class)->findBy(['tipoIdTipo' => $idTipo ]);    //idTipo es lo que recibo como parametro
        
       return $this->json($ramas);
    }


# ------------- install TCPDF Bundle
composer require qipsius/tcpdf-bundle


# ------------- volver todo atras
git reset --hard

# -------------------- User Login y toda su logica --------------------------------------
composer require symfony/security-bundle

php bin/console make:user **_ si no esta la clase usuario  _**

**_ Si ya esta el usuario creado fijarse que tenga _**
use App\Repository\UserRepository;
use Symfony\Component\Security\Core\User\PasswordAuthenticatedUserInterface;
use Symfony\Component\Security\Core\User\UserInterface; 

**
 * @ORM\Entity(repositoryClass=UserRepository::class)
 */
class User implements UserInterface, PasswordAuthenticatedUserInterface
{

   /**
     * @ORM\Column(type="json")
     */
    private $roles = [];

    /**
     * The public representation of the user (e.g. a username, an email address, etc.)
     *
     * @see UserInterface
     */
    public function getUserIdentifier(): string
    {
        return (string) $this->username;   
    }

      /**
     * Returning a salt is only needed, if you are not using a modern
     * hashing algorithm (e.g. bcrypt or sodium) in your security.yaml.
     *
     * @see UserInterface
     */
    public function getSalt(): ?string
    {
        return null;
    }

    /**
     * @see UserInterface
     */
    public function eraseCredentials()
    {
        // If you store any temporary, sensitive data on the user, clear it here
        // $this->plainPassword = null;
    }

  **_ al vencerse la sesion que redirija al login _**


   access_control:     **_( en el security.yml)_** 
        - { path: ^/login, roles: IS_AUTHENTICATED_ANONYMOUSLY }
        - { path: ^/denegado, roles: IS_AUTHENTICATED_ANONYMOUSLY }
        - { path: ^/, roles: IS_AUTHENTICATED }

  **_  y todo lo que faltes arreglarlo con el de getters y setters ja _**

 **_ crear un UserRepository _**
<?php

namespace App\Repository;

use App\Entity\User;
use Doctrine\Bundle\DoctrineBundle\Repository\ServiceEntityRepository;
use Doctrine\Persistence\ManagerRegistry;
use Symfony\Bridge\Doctrine\Security\User\UserLoaderInterface;


class UserRepository extends ServiceEntityRepository implements UserLoaderInterface
{
    public function __construct(ManagerRegistry $registry)
    {
        parent::__construct($registry, User::class);
    }


    public function loadUserByIdentifier(string $usernameOrEmail): ?User
    {
        $entityManager = $this->getEntityManager();

        return $entityManager->createQuery(
                'SELECT u
                FROM App\Entity\User u
                WHERE u.username = :query
                OR u.email = :query'
            )
            ->setParameter('query', $usernameOrEmail)
            ->getOneOrNullResult();
    }

    /** @deprecated since Symfony 5.3 */
    public function loadUserByUsername(string $usernameOrEmail): ?User
    {
        return $this->loadUserByIdentifier($usernameOrEmail);
    }
}

**_ en la terminal __**
php bin/console make:controller Login


# ------------------- scrip de filtro para tabla  -------------

**_arriba del titulo __**

<div class="container-fluid">
<div class="row">

acordarse de cerrarlo abajo de todo, donde termina la tabla

**_ el box __**
 <input id="buscar" type="text" class="form-control" placeholder="Escriba algo para filtrar" />

**_ cuando la tabla inicia poner este nombre __**
<table id="tabla" class="table table-striped">

**_ este es el scrip __**
var busqueda = document.getElementById('buscar');
    var table = document.getElementById("tabla").tBodies[0];

    buscaTabla = function(){
      texto = busqueda.value.toLowerCase();
      var r=0;
      while(row = table.rows[r++])
      {
        if ( row.innerText.toLowerCase().indexOf(texto) !== -1 )
          row.style.display = null;
        else
          row.style.display = 'none';
      }
    }

    busqueda.addEventListener('keyup', buscaTabla);

  # ----------------------- si me sale error que falta algo del comoposer o no anda la instalacion etc
  /var/www/html/inventario_bienesv2$ php8.1 /usr/local/bin/composer install
  