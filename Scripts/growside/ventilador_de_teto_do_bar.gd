class_name VentiladorDeTetoDoBar
extends RefCounted

## Fatia 2363: ventilador de teto girava a brisa e cada visita rendia prata

const PRECO_VENTITETO := 5938
const GORJETA_VENTITETO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VENTITETO)
	comprada = true

static func gorjeta_ventiteto() -> int:
	return GORJETA_VENTITETO if comprada else 0
