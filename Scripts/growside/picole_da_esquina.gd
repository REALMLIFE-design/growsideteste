class_name PicoleDaEsquina
extends RefCounted

## Fatia 1859: o picolé da esquina derretia mais rápido que a caminhada pra casa e a molecada que lambia o picolé da esquina disputava o último gole da embalagem e cada visita rendia prata

const PRECO_picole := 4426
const GORJETA_picole := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_picole)
	comprada = true

static func gorjeta_picole() -> int:
	return GORJETA_picole if comprada else 0
