<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * Bien
 *
 * @ORM\Table(name="bien", indexes={@ORM\Index(name="fk_bien_user2_idx", columns={"id_user"}), @ORM\Index(name="fk_bien_tipo_adquisicion1_idx", columns={"tipo_adquisicion_idtipo_adquisicion"}), @ORM\Index(name="fk_bien_rama1_idx", columns={"rama_id_rama"}), @ORM\Index(name="fk_bien_proveedor1_idx", columns={"proveedor_id_proveedor"}), @ORM\Index(name="fk_bien_cabecera_factura1_idx", columns={"cabecera_factura_id_cabecera_factura"})})
 * @ORM\Entity
 */
class Bien {

    /**
     * @var int
     *
     * @ORM\Column(name="id_bien", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idBien;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_adquisicion", type="date", nullable=false)
     */
    private $fechaAdquisicion;

    /**
     * @var string
     *
     * @ORM\Column(name="codigo", type="string", length=45, nullable=false, options={"comment"="codico unico generado por sistema"})
     */
    private $codigo;

    /**
     * @var string|null
     *
     * @ORM\Column(name="nro_serie", type="string", length=45, nullable=true)
     */
    private $nroSerie;

    /**
     * @var string|null
     *
     * @ORM\Column(name="nro_sari", type="string", length=45, nullable=true)
     */
    private $nroSari;

    /**
     * @var string|null
     *
     * @ORM\Column(name="nro_imei", type="string", length=45, nullable=true)
     */
    private $nroImei;

    /**
     * @var string|null
     *
     * @ORM\Column(name="marca", type="string", length=100, nullable=true)
     */
    private $marca;

    /**
     * @var string|null
     *
     * @ORM\Column(name="modelo", type="string", length=100, nullable=true)
     */
    private $modelo;

    /**
     * @var string|null
     *
     * @ORM\Column(name="estado", type="string", length=100, nullable=true, options={"comment"="refiere a la condicion del bien de uso al momento de la adquisicion (Nuevo - Usado - Buen estado - Mal estado)"})
     */
    private $estado;

    /**
     * @var string|null
     *
     * @ORM\Column(name="color", type="string", length=45, nullable=true)
     */
    private $color;

    /**
     * @var string|null
     *
     * @ORM\Column(name="descripcion_observacion", type="string", length=255, nullable=true, options={"comment"="alguna caracteristica mas del bien adquirido"})
     */
    private $descripcionObservacion;

    /**
     * @var string|null
     *
     * @ORM\Column(name="nro_licitacion", type="string", length=45, nullable=true)
     */
    private $nroLicitacion;

    /**
     * @var string|null
     *
     * @ORM\Column(name="expte_licitacion", type="string", length=45, nullable=true)
     */
    private $expteLicitacion;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_licitacion", type="date", nullable=true)
     */
    private $fechaLicitacion;

    /**
     * @var string|null
     *
     * @ORM\Column(name="nro_resolucion_comLicitacion", type="string", length=45, nullable=true)
     */
    private $nroResolucionComlicitacion;

    /**
     * @var string|null
     *
     * @ORM\Column(name="nro_gestion_directa", type="string", length=45, nullable=true)
     */
    private $nroGestionDirecta;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_gestion_directa", type="date", nullable=true)
     */
    private $fechaGestionDirecta;

    /**
     * @var string|null
     *
     * @ORM\Column(name="expte_gestion_directa", type="string", length=45, nullable=true)
     */
    private $expteGestionDirecta;

    /**
     * @var string|null
     *
     * @ORM\Column(name="nro_resolucion_compDirecta", type="string", length=45, nullable=true)
     */
    private $nroResolucionCompdirecta;

    /**
     * @var string|null
     *
     * @ORM\Column(name="iniciador", type="string", length=255, nullable=true)
     */
    private $iniciador;

    /**
     * @var string|null
     *
     * @ORM\Column(name="observacion", type="string", length=255, nullable=true)
     */
    private $observacion;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_alta", type="datetime", nullable=false)
     */
    private $fechaAlta;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_baja", type="datetime", nullable=true, options={"comment"="baja solo por error de carga"})
     */
    private $fechaBaja;

    /**
     * @var \Movimiento
     *
     * @ORM\ManyToOne(targetEntity="Movimiento")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="ultimo_id_movimiento", referencedColumnName="id_movimiento")
     * })
     */
    private $ultimoIdMovimiento;

    /**
     * @var float|null
     *
     * @ORM\Column(name="cantidad", type="float", precision=10, scale=0, nullable=true)
     */
    private $cantidad;

    /**
     * @var \CabeceraFactura
     *
     * @ORM\ManyToOne(targetEntity="CabeceraFactura")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="cabecera_factura_id_cabecera_factura", referencedColumnName="id_cabecera_factura",nullable=true)
     * })
     */
    private $cabeceraFacturaIdCabeceraFactura;

    /**
     * @var \Proveedor
     *
     * @ORM\ManyToOne(targetEntity="Proveedor")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="proveedor_id_proveedor", referencedColumnName="id_proveedor",nullable=true)
     * })
     */
    private $proveedorIdProveedor;

    /**
     * @var \Rama
     *
     * @ORM\ManyToOne(targetEntity="Rama")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="rama_id_rama", referencedColumnName="id_rama")
     * })
     */
    private $ramaIdRama;
    /**
     * @var \TipoAdquisicion
     *
     * @ORM\ManyToOne(targetEntity="TipoAdquisicion")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="tipo_adquisicion_idtipo_adquisicion", referencedColumnName="idtipo_adquisicion")
     * })
     */
    private $tipoAdquisicionIdtipoAdquisicion;

    /**
     * @var \User
     *
     * @ORM\ManyToOne(targetEntity="User")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="id_user", referencedColumnName="id")
     * })
     */
    private $idUser;
    
    
      /**
     * @var \ControlInventarioH
     *
     * @ORM\ManyToOne(targetEntity="ControlInventarioH")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="ultimo_id_control", referencedColumnName="id_control")
     * })
     */
    private $ultimoIdControl;
    

    public function getIdBien(): ?int {
        return $this->idBien;
    }

    public function getFechaAdquisicion(): ?\DateTimeInterface {
        return $this->fechaAdquisicion;
    }

    public function setFechaAdquisicion(\DateTimeInterface $fechaAdquisicion): self {
        $this->fechaAdquisicion = $fechaAdquisicion;

        return $this;
    }

    public function getCodigo(): ?string {
        return $this->codigo;
    }

    public function setCodigo(string $codigo): self {
        $this->codigo = $codigo;

        return $this;
    }

    public function getNroSerie(): ?string {
        return $this->nroSerie;
    }

    public function setNroSerie(?string $nroSerie): self {
        $this->nroSerie = $nroSerie;

        return $this;
    }

    public function getNroSari(): ?string {
        return $this->nroSari;
    }

    public function setNroSari(?string $nroSari): self {
        $this->nroSari = $nroSari;

        return $this;
    }

    public function getNroImei(): ?string {
        return $this->nroImei;
    }

    public function setNroImei(?string $nroImei): self {
        $this->nroImei = $nroImei;

        return $this;
    }

    public function getMarca(): ?string {
        return $this->marca;
    }

    public function setMarca(?string $marca): self {
        $this->marca = $marca;

        return $this;
    }

    public function getModelo(): ?string {
        return $this->modelo;
    }

    public function setModelo(?string $modelo): self {
        $this->modelo = $modelo;

        return $this;
    }

    public function getEstado(): ?string {
        return $this->estado;
    }

    public function setEstado(?string $estado): self {
        $this->estado = $estado;

        return $this;
    }

    public function getColor(): ?string {
        return $this->color;
    }

    public function setColor(?string $color): self {
        $this->color = $color;

        return $this;
    }

    public function getDescripcionObservacion(): ?string {
        return $this->descripcionObservacion;
    }

    public function setDescripcionObservacion(?string $descripcionObservacion): self {
        $this->descripcionObservacion = $descripcionObservacion;

        return $this;
    }

    public function getNroLicitacion(): ?string {
        return $this->nroLicitacion;
    }

    public function setNroLicitacion(?string $nroLicitacion): self {
        $this->nroLicitacion = $nroLicitacion;

        return $this;
    }

    public function getExpteLicitacion(): ?string {
        return $this->expteLicitacion;
    }

    public function setExpteLicitacion(?string $expteLicitacion): self {
        $this->expteLicitacion = $expteLicitacion;

        return $this;
    }

    public function getFechaLicitacion(): ?\DateTimeInterface {
        return $this->fechaLicitacion;
    }

    public function setFechaLicitacion(?\DateTimeInterface $fechaLicitacion): self {
        $this->fechaLicitacion = $fechaLicitacion;

        return $this;
    }

    public function getNroResolucionComlicitacion(): ?string {
        return $this->nroResolucionComlicitacion;
    }

    public function setNroResolucionComlicitacion(?string $nroResolucionComlicitacion): self {
        $this->nroResolucionComlicitacion = $nroResolucionComlicitacion;

        return $this;
    }

    public function getNroGestionDirecta(): ?string {
        return $this->nroGestionDirecta;
    }

    public function setNroGestionDirecta(?string $nroGestionDirecta): self {
        $this->nroGestionDirecta = $nroGestionDirecta;

        return $this;
    }

    public function getFechaGestionDirecta(): ?\DateTimeInterface {
        return $this->fechaGestionDirecta;
    }

    public function setFechaGestionDirecta(?\DateTimeInterface $fechaGestionDirecta): self {
        $this->fechaGestionDirecta = $fechaGestionDirecta;

        return $this;
    }

    public function getExpteGestionDirecta(): ?string {
        return $this->expteGestionDirecta;
    }

    public function setExpteGestionDirecta(?string $expteGestionDirecta): self {
        $this->expteGestionDirecta = $expteGestionDirecta;

        return $this;
    }

    public function getNroResolucionCompdirecta(): ?string {
        return $this->nroResolucionCompdirecta;
    }

    public function setNroResolucionCompdirecta(?string $nroResolucionCompdirecta): self {
        $this->nroResolucionCompdirecta = $nroResolucionCompdirecta;

        return $this;
    }

    public function getIniciador(): ?string {
        return $this->iniciador;
    }

    public function setIniciador(?string $iniciador): self {
        $this->iniciador = $iniciador;

        return $this;
    }

    public function getObservacion(): ?string {
        return $this->observacion;
    }

    public function setObservacion(?string $observacion): self {
        $this->observacion = $observacion;

        return $this;
    }

    public function getFechaAlta(): ?\DateTimeInterface {
        return $this->fechaAlta;
    }

    public function setFechaAlta(\DateTimeInterface $fechaAlta): self {
        $this->fechaAlta = $fechaAlta;

        return $this;
    }

    public function getFechaBaja(): ?\DateTimeInterface {
        return $this->fechaBaja;
    }

    public function setFechaBaja(?\DateTimeInterface $fechaBaja): self {
        $this->fechaBaja = $fechaBaja;

        return $this;
    }

    public function getUltimoIdMovimiento(): ?Movimiento {
        return $this->ultimoIdMovimiento;
    }

    public function setUltimoIdMovimiento(?Movimiento $ultimoIdMovimiento): self {
        $this->ultimoIdMovimiento = $ultimoIdMovimiento;

        return $this;
    }

    public function getCantidad(): ?float {
        return $this->cantidad;
    }

    public function setCantidad(?float $cantidad): self {
        $this->cantidad = $cantidad;

        return $this;
    }

    public function getCabeceraFacturaIdCabeceraFactura(): ?CabeceraFactura {
        return $this->cabeceraFacturaIdCabeceraFactura;
    }

    public function setCabeceraFacturaIdCabeceraFactura(?CabeceraFactura $cabeceraFacturaIdCabeceraFactura): self {
        $this->cabeceraFacturaIdCabeceraFactura = $cabeceraFacturaIdCabeceraFactura;

        return $this;
    }

    public function getProveedorIdProveedor(): ?Proveedor {
        return $this->proveedorIdProveedor;
    }

    public function setProveedorIdProveedor(?Proveedor $proveedorIdProveedor): self {
        $this->proveedorIdProveedor = $proveedorIdProveedor;

        return $this;
    }

    public function getRamaIdRama(): ?Rama {
        return $this->ramaIdRama;
    }

    public function setRamaIdRama(?Rama $ramaIdRama): self {
        $this->ramaIdRama = $ramaIdRama;

        return $this;
    }

    public function getTipoAdquisicionIdtipoAdquisicion(): ?TipoAdquisicion {
        return $this->tipoAdquisicionIdtipoAdquisicion;
    }

    public function setTipoAdquisicionIdtipoAdquisicion(?TipoAdquisicion $tipoAdquisicionIdtipoAdquisicion): self {
        $this->tipoAdquisicionIdtipoAdquisicion = $tipoAdquisicionIdtipoAdquisicion;

        return $this;
    }

    public function getIdUser(): ?User {
        return $this->idUser;
    }

    public function setIdUser(?User $idUser): self {
        $this->idUser = $idUser;

        return $this;
    }

     public function getUltimoIdControl(): ?ControlInventarioH {
        return $this->ultimoIdControl;
    }

    public function setUltimoIdControl(?ControlInventarioH $ultimoIdControl): self {
        $this->ultimoIdControl = $ultimoIdControl;

        return $this;
    }
 
}
