class_name SacoleDoPonto
extends RefCounted

## Fatia 1837: o sacolé do ponto congelava no freezer da porta pro calor da tarde e a molecada que comprava o sacolé do ponto mordia o saquinho na calçada e cada visita rendia prata

const PRECO_sacole := 4360
const GORJETA_sacole := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sacole)
	comprada = true

static func gorjeta_sacole() -> int:
	return GORJETA_sacole if comprada else 0
