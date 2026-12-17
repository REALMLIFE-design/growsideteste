class_name PebeteDoBoletim
extends RefCounted

const PRECO_PEBETE := 2452
const GORJETA_PEBETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PEBETE)
	comprada = true

static func gorjeta_boletim() -> int:
	return GORJETA_PEBETE if comprada else 0
