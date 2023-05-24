<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * Asignacion
 *
 * @ORM\Table(name="cese_movimiento", indexes={@ORM\Index(name="fk_cese_movimiento_movimiento1_idx", columns={"movimiento_id_movimiento"})})
 * @ORM\Entity
 */
class CeseMovimiento {

    /**
     * @var int
     *
     * @ORM\Column(name="idcese", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idcese;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_cese", type="date", nullable=true)
     */
    private $fechaCese;

    /**
     * @var string|null
     *
     * @ORM\Column(name="observacion", type="string", length=255, nullable=true)
     */
    private $observacion;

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
     * @var \Movimiento
     *
     * @ORM\ManyToOne(targetEntity="Movimiento")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="movimiento_id_movimiento_cese", referencedColumnName="id_movimiento")
     * })
     */
    private $movimientoIdMovimientoCese;

    /**
     * @var \Movimiento
     *
     * @ORM\ManyToOne(targetEntity="Movimiento")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="movimiento_id_movimiento_new", referencedColumnName="id_movimiento")
     * })
     */
    private $movimientoIdMovimientoNew;

    public function getIdcese(): ?int {
        return $this->idcese;
    }

    public function getFechaCese(): ?\DateTimeInterface {
        return $this->fechaCese;
    }

    public function setFechaCese(?\DateTimeInterface $fechaCese): self {
        $this->fechaCese = $fechaCese;

        return $this;
    }

    public function getObservacion(): ?string {
        return $this->observacion;
    }

    public function setObservacion(?string $observacion): self {
        $this->observacion = $observacion;

        return $this;
    }

    public function getMovimientoIdMovimiento(): ?Movimiento {
        return $this->movimientoIdMovimiento;
    }

    public function setMovimientoIdMovimiento(?Movimiento $movimientoIdMovimiento): self {
        $this->movimientoIdMovimiento = $movimientoIdMovimiento;

        return $this;
    }

    public function getMovimientoIdMovimientoCese(): ?Movimiento {
        return $this->movimientoIdMovimientoCese;
    }

    public function setMovimientoIdMovimientoCese(?Movimiento $movimientoIdMovimientoCese): self {
        $this->movimientoIdMovimientoCese = $movimientoIdMovimientoCese;

        return $this;
    }

    
    public function getMovimientoIdMovimientoNew(): ?Movimiento {
        return $this->movimientoIdMovimientoNew;
    }

    public function setMovimientoIdMovimientoNew(?Movimiento $movimientoIdMovimientoNew): self {
        $this->movimientoIdMovimientoNew = $movimientoIdMovimientoNew;

        return $this;
    }
}
