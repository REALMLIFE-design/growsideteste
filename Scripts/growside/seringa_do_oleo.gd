class_name SeringaDoOleo
extends RefCounted

const PRECO_SERINGA := 2422
const GORJETA_SERINGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SERINGA)
	comprada = true

static func gorjeta_oleo() -> int:
	return GORJETA_SERINGA if comprada else 0
