<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * DevolucionReparador
 *
 * @ORM\Table(name="devolucion_reparador", indexes={@ORM\Index(name="fk_devolucion_reparador_movimiento1_idx", columns={"movimiento_id_movimiento"}), @ORM\Index(name="fk_devolucion_reparador_envio_reparacion1_idx", columns={"envio_reparacion_id_envio_reparacion"})})
 * @ORM\Entity
 */
class DevolucionReparador
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_devolucion_reparador", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idDevolucionReparador;

    /**
     * @var string
     *
     * @ORM\Column(name="condicion", type="string", length=0, nullable=false)
     */
    private $condicion;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_devolucion", type="date", nullable=false)
     */
    private $fechaDevolucion;

    /**
     * @var string
     *
     * @ORM\Column(name="apenom_receptor", type="string", length=255, nullable=false)
     */
    private $apenomReceptor;

    /**
     * @var string|null
     *
     * @ORM\Column(name="observacion", type="string", length=255, nullable=true)
     */
    private $observacion;

    /**
     * @var \EnvioReparacion
     *
     * @ORM\ManyToOne(targetEntity="EnvioReparacion")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="envio_reparacion_id_envio_reparacion", referencedColumnName="id_envio_reparacion")
     * })
     */
    private $envioReparacionIdEnvioReparacion;

    /**
     * @var \Movimiento
     *
     * @ORM\ManyToOne(targetEntity="Movimiento")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="movimiento_id_movimiento", referencedColumnName="id_movimiento")
     * })
     */
    private $movimientoIdMovimiento;

    public function getIdDevolucionReparador(): ?int
    {
        return $this->idDevolucionReparador;
    }

    public function getCondicion(): ?string
    {
        return $this->condicion;
    }

    public function setCondicion(string $condicion): self
    {
        $this->condicion = $condicion;

        return $this;
    }

    public function getFechaDevolucion(): ?\DateTimeInterface
    {
        return $this->fechaDevolucion;
    }

    public function setFechaDevolucion(\DateTimeInterface $fechaDevolucion): self
    {
        $this->fechaDevolucion = $fechaDevolucion;

        return $this;
    }

    public function getApenomReceptor(): ?string
    {
        return $this->apenomReceptor;
    }

    public function setApenomReceptor(string $apenomReceptor): self
    {
        $this->apenomReceptor = $apenomReceptor;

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

    public function getEnvioReparacionIdEnvioReparacion(): ?EnvioReparacion
    {
        return $this->envioReparacionIdEnvioReparacion;
    }

    public function setEnvioReparacionIdEnvioReparacion(?EnvioReparacion $envioReparacionIdEnvioReparacion): self
    {
        $this->envioReparacionIdEnvioReparacion = $envioReparacionIdEnvioReparacion;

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


}
