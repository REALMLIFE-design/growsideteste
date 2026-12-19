class_name BasqueteDaEsquina
extends RefCounted

## Fatia 1759: o basquete da esquina pendurava na parede do quarteirão e a criança que enterrava no basquete da esquina arrumava torcida na calçada e cada visita rendia prata

const PRECO_basquete := 4126
const GORJETA_basquete := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_basquete)
	comprada = true

static func gorjeta_basquete() -> int:
	return GORJETA_basquete if comprada else 0
