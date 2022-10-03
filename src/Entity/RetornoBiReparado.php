<?php

namespace App\Entity;

use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;

/**
 * RetornoBiReparado
 *
 * @ORM\Table(name="retorno_bi_reparado", indexes={@ORM\Index(name="fk_retorno_bi_reparado_bi_daniado1_idx", columns={"bi_daniado_id_bi_daniado"}), @ORM\Index(name="fk_retorno_bi_reparado_movimiento1_idx", columns={"movimiento_id_movimiento"})})
 * @ORM\Entity
 */
class RetornoBiReparado
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_retorno_bi_reparado", type="integer", nullable=false, options={"comment"="nro de comprobante bi reparado"})
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idRetornoBiReparado;

    /**
     * @var \DateTime
     *
     * @ORM\Column(name="fecha_retorno", type="date", nullable=false)
     */
    private $fechaRetorno;

    /**
     * @var string|null
     *
     * @ORM\Column(name="apenom_responsable_entrega", type="string", length=255, nullable=true)
     */
    private $apenomResponsableEntrega;

    /**
     * @var string|null
     *
     * @ORM\Column(name="apenom_receptor_firmante", type="string", length=255, nullable=true)
     */
    private $apenomReceptorFirmante;

    /**
     * @var string|null
     *
     * @ORM\Column(name="observacion", type="string", length=255, nullable=true)
     */
    private $observacion;

    /**
     * @var \DateTime|null
     *
     * @ORM\Column(name="fecha_baja", type="date", nullable=true, options={"comment"="solo por error de carga"})
     */
    private $fechaBaja;

    /**
     * @var \BiDaniado
     *
     * @ORM\ManyToOne(targetEntity="BiDaniado")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="bi_daniado_id_bi_daniado", referencedColumnName="id_bi_daniado")
     * })
     */
    private $biDaniadoIdBiDaniado;

    /**
     * @var \Movimiento
     *
     * @ORM\ManyToOne(targetEntity="Movimiento")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="movimiento_id_movimiento", referencedColumnName="id_movimiento")
     * })
     */
    private $movimientoIdMovimiento;

    public function getIdRetornoBiReparado(): ?int
    {
        return $this->idRetornoBiReparado;
    }

    public function getFechaRetorno(): ?\DateTimeInterface
    {
        return $this->fechaRetorno;
    }

    public function setFechaRetorno(\DateTimeInterface $fechaRetorno): self
    {
        $this->fechaRetorno = $fechaRetorno;

        return $this;
    }

    public function getApenomResponsableEntrega(): ?string
    {
        return $this->apenomResponsableEntrega;
    }

    public function setApenomResponsableEntrega(?string $apenomResponsableEntrega): self
    {
        $this->apenomResponsableEntrega = $apenomResponsableEntrega;

        return $this;
    }

    public function getApenomReceptorFirmante(): ?string
    {
        return $this->apenomReceptorFirmante;
    }

    public function setApenomReceptorFirmante(?string $apenomReceptorFirmante): self
    {
        $this->apenomReceptorFirmante = $apenomReceptorFirmante;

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

    public function getBiDaniadoIdBiDaniado(): ?BiDaniado
    {
        return $this->biDaniadoIdBiDaniado;
    }

    public function setBiDaniadoIdBiDaniado(?BiDaniado $biDaniadoIdBiDaniado): self
    {
        $this->biDaniadoIdBiDaniado = $biDaniadoIdBiDaniado;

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
