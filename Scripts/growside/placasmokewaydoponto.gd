class_name PlacaSmokeWayDoPonto
extends RefCounted

## Fatia 1242: a placa SMOKE WAY cravejada na fachada do ponto brilhava sob o sol do campo e a visita via de longe e ja vinha sabendo o que queria e cada visita rendia prata

const PRECO_PLACA_SW := 2587
const GORJETA_PLACA_SW := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PLACA_SW)
	comprada = true

static func gorjeta_placa_sw() -> int:
	return GORJETA_PLACA_SW if comprada else 0
