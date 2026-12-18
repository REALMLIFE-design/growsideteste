class_name MilhoCozidoDoBar
extends RefCounted

## Fatia 2298: milho cozido que esquentava a mao no frio e cada visita rendia prata

const PRECO_MILHOCOZIDO := 5743
const GORJETA_MILHOCOZIDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MILHOCOZIDO)
	comprada = true

static func gorjeta_milhocozido() -> int:
	return GORJETA_MILHOCOZIDO if comprada else 0
