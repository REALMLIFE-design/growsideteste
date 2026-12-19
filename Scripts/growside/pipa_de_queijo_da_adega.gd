class_name PipaDeQueijoDaAdega
extends RefCounted

## Fatia 2145: a pipa de queijo da adega curava a peça na salmoura de sempre e cada visita rendia prata

const PRECO_PIPAQUEIJO := 5284
const GORJETA_PIPAQUEIJO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIPAQUEIJO)
	comprada = true

static func gorjeta_pipaqueijo() -> int:
	return GORJETA_PIPAQUEIJO if comprada else 0
