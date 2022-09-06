<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * EnvioReparacion
 *
 * @ORM\Table(name="envio_reparacion", indexes={@ORM\Index(name="fk_envio_reparacion_reparador1_idx", columns={"reparador_id_reparador"}), @ORM\Index(name="fk_envio_reparacion_movimiento1_idx", columns={"movimiento_id_movimiento"}), @ORM\Index(name="fk_envio_reparacion_bi_daniado1_idx", columns={"bi_daniado_id_bi_daniado"})})
 * @ORM\Entity
 */
class EnvioReparacion
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_envio_reparacion", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idEnvioReparacion;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_envio", type="date", nullable=true)
     */
    private $fechaEnvio;

    /**
     * @var string
     *
     * @ORM\Column(name="tipo_reparacion", type="string", length=0, nullable=false)
     */
    private $tipoReparacion;

    /**
     * @var int
     *
     * @ORM\Column(name="reparador", type="integer", nullable=false)
     */
    private $reparador;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_estimada_devolucion", type="date", nullable=true)
     */
    private $fechaEstimadaDevolucion;

    /**
     * @var string|null
     *
     * @ORM\Column(name="domicilio reparador", type="string", length=45, nullable=true)
     */
    private $domicilioReparador;

    /**
     * @var string
     *
     * @ORM\Column(name="contacto_reparador", type="string", length=45, nullable=false, options={"comment"="nombre o dato de con quien comunicarse"})
     */
    private $contactoReparador;

    /**
     * @var string
     *
     * @ORM\Column(name="telefono", type="string", length=45, nullable=false)
     */
    private $telefono;

    /**
     * @var string|null
     *
     * @ORM\Column(name="email", type="string", length=45, nullable=true)
     */
    private $email;

    /**
     * @var string|null
     *
     * @ORM\Column(name="observacion", type="string", length=255, nullable=true)
     */
    private $observacion;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_baja", type="datetime", nullable=true, options={"comment"="solo por error de carga"})
     */
    private $fechaBaja;

    /**
     * @var \Reparador
     *
     * @ORM\ManyToOne(targetEntity="Reparador")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="reparador_id_reparador", referencedColumnName="id_reparador")
     * })
     */
    private $reparadorIdReparador;

    /**
     * @var \Movimiento
     *
     * @ORM\ManyToOne(targetEntity="Movimiento")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="movimiento_id_movimiento", referencedColumnName="id_movimiento")
     * })
     */
    private $movimientoIdMovimiento;

    /**
     * @var \BiDaniado
     *
     * @ORM\ManyToOne(targetEntity="BiDaniado")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="bi_daniado_id_bi_daniado", referencedColumnName="id_bi_daniado")
     * })
     */
    private $biDaniadoIdBiDaniado;

    public function getIdEnvioReparacion(): ?int
    {
        return $this->idEnvioReparacion;
    }

    public function getFechaEnvio(): ?\DateTimeInterface
    {
        return $this->fechaEnvio;
    }

    public function setFechaEnvio(?\DateTimeInterface $fechaEnvio): self
    {
        $this->fechaEnvio = $fechaEnvio;

        return $this;
    }

    public function getTipoReparacion(): ?string
    {
        return $this->tipoReparacion;
    }

    public function setTipoReparacion(string $tipoReparacion): self
    {
        $this->tipoReparacion = $tipoReparacion;

        return $this;
    }

    public function getReparador(): ?int
    {
        return $this->reparador;
    }

    public function setReparador(int $reparador): self
    {
        $this->reparador = $reparador;

        return $this;
    }

    public function getFechaEstimadaDevolucion(): ?\DateTimeInterface
    {
        return $this->fechaEstimadaDevolucion;
    }

    public function setFechaEstimadaDevolucion(?\DateTimeInterface $fechaEstimadaDevolucion): self
    {
        $this->fechaEstimadaDevolucion = $fechaEstimadaDevolucion;

        return $this;
    }

    public function getDomicilioReparador(): ?string
    {
        return $this->domicilioReparador;
    }

    public function setDomicilioReparador(?string $domicilioReparador): self
    {
        $this->domicilioReparador = $domicilioReparador;

        return $this;
    }

    public function getContactoReparador(): ?string
    {
        return $this->contactoReparador;
    }

    public function setContactoReparador(string $contactoReparador): self
    {
        $this->contactoReparador = $contactoReparador;

        return $this;
    }

    public function getTelefono(): ?string
    {
        return $this->telefono;
    }

    public function setTelefono(string $telefono): self
    {
        $this->telefono = $telefono;

        return $this;
    }

    public function getEmail(): ?string
    {
        return $this->email;
    }

    public function setEmail(?string $email): self
    {
        $this->email = $email;

        return $this;
    }

    public function getObservacion(): ?string
    {
        return $this->observacion;
    }

    public function setObservacion(?string $observacion): self
    {
        $this->observacion = $observacion;

        return $this;
    }

    public function getFechaBaja(): ?\DateTimeInterface
    {
        return $this->fechaBaja;
    }

    public function setFechaBaja(?\DateTimeInterface $fechaBaja): self
    {
        $this->fechaBaja = $fechaBaja;

        return $this;
    }

    public function getReparadorIdReparador(): ?Reparador
    {
        return $this->reparadorIdReparador;
    }

    public function setReparadorIdReparador(?Reparador $reparadorIdReparador): self
    {
        $this->reparadorIdReparador = $reparadorIdReparador;

        return $this;
    }

    public function getMovimientoIdMovimiento(): ?Movimiento
    {
        return $this->movimientoIdMovimiento;
    }

    public function setMovimientoIdMovimiento(?Movimiento $movimientoIdMovimiento): self
    {
        $this->movimientoIdMovimiento = $movimientoIdMovimiento;

        return $this;
    }

    public function getBiDaniadoIdBiDaniado(): ?BiDaniado
    {
        return $this->biDaniadoIdBiDaniado;
    }

    public function setBiDaniadoIdBiDaniado(?BiDaniado $biDaniadoIdBiDaniado): self
    {
        $this->biDaniadoIdBiDaniado = $biDaniadoIdBiDaniado;

        return $this;
    }


}
