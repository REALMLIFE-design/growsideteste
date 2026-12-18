class_name CanudoDePapelDoBar
extends RefCounted

## Fatia 2403: Canudo de papel no pote do bar e cada visita rendia prata

const PRECO_canudo := 6058
const GORJETA_canudo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canudo)
	comprada = true

static func gorjeta_canudo() -> int:
	return GORJETA_canudo if comprada else 0
