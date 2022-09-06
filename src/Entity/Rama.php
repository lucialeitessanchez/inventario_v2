<?php

namespace App\Entity;

use Doctrine\ORM\Mapping as ORM;

/**
 * Rama
 *
 * @ORM\Table(name="rama", indexes={@ORM\Index(name="fk_rama_tipo1_idx", columns={"tipo_id_tipo"})})
 * @ORM\Entity
 */
class Rama
{
    /**
     * @var int
     *
     * @ORM\Column(name="id_rama", type="integer", nullable=false)
     * @ORM\Id
     * @ORM\GeneratedValue(strategy="IDENTITY")
     */
    private $idRama;

    /**
     * @var string|null
     *
     * @ORM\Column(name="rama", type="string", length=45, nullable=true)
     */
    private $rama;

    /**
     * @var string
     *
     * @ORM\Column(name="unidad_medida", type="string", length=45, nullable=false)
     */
    private $unidadMedida;

    /**
     * @var string|null
     *
     * @ORM\Column(name="sub_clasificacion", type="string", length=0, nullable=true)
     */
    private $subClasificacion;

    /**
     * @var \Tipo
     *
     * @ORM\ManyToOne(targetEntity="Tipo")
     * @ORM\JoinColumns({
     *   @ORM\JoinColumn(name="tipo_id_tipo", referencedColumnName="id_tipo")
     * })
     */
    private $tipoIdTipo;

    public function getIdRama(): ?int
    {
        return $this->idRama;
    }

    public function getRama(): ?string
    {
        return $this->rama;
    }

    public function setRama(?string $rama): self
    {
        $this->rama = $rama;

        return $this;
    }

    public function getUnidadMedida(): ?string
    {
        return $this->unidadMedida;
    }

    public function setUnidadMedida(string $unidadMedida): self
    {
        $this->unidadMedida = $unidadMedida;

        return $this;
    }

    public function getSubClasificacion(): ?string
    {
        return $this->subClasificacion;
    }

    public function setSubClasificacion(?string $subClasificacion): self
    {
        $this->subClasificacion = $subClasificacion;

        return $this;
    }

    public function getTipoIdTipo(): ?Tipo
    {
        return $this->tipoIdTipo;
    }

    public function setTipoIdTipo(?Tipo $tipoIdTipo): self
    {
        $this->tipoIdTipo = $tipoIdTipo;

        return $this;
    }

    public function __toString() {
        return strval($this->getRama()); }

}
