class_name VentiladorDoBar
extends RefCounted

## Fatia 2703: o ventilador de gira gira do bar espalhava o cheiro da fritura e a visita que sentava na frente dele alongava o papo e cada visita rendia prata

const PRECO_VENTILADOR := 6958
const GORJETA_VENTILADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VENTILADOR)
	comprada = true

static func gorjeta_ventilador() -> int:
	return GORJETA_VENTILADOR if comprada else 0
