class_name TapeteDoBar
extends RefCounted

## Fatia 2208: o tapete do bar limpou a sola na porta de sempre e cada visita rendia prata

const PRECO_TAPETE := 5473
const GORJETA_TAPETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAPETE)
	comprada = true

static func gorjeta_tapete() -> int:
	return GORJETA_TAPETE if comprada else 0
