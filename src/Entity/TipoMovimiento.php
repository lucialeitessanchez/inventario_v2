<?php

namespace App\Entity;

use Doctrine\ORM\Mapping as ORM;

/**
 * TipoMovimiento
 *
 * @ORM\Table(name="tipo_movimiento")
 * @ORM\Entity
 */
class TipoMovimiento
{
    /**
     * @var int
     *
     * @ORM\Column(name="idtipo_movimiento", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idtipoMovimiento;

    /**
     * @var string
     *
     * @ORM\Column(name="movimiento", type="string", length=45, nullable=false)
     */
    private $movimiento;

    public function getIdtipoMovimiento(): ?int
    {
        return $this->idtipoMovimiento;
    }

    public function getMovimiento(): ?string
    {
        return $this->movimiento;
    }

    public function setMovimiento(string $movimiento): self
    {
        $this->movimiento = $movimiento;

        return $this;
    }


}
