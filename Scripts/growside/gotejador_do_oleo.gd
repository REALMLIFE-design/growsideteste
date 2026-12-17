class_name GotejadorDoOleo
extends RefCounted

const PRECO_GOTEJADOR := 2212
const GORJETA_GOTEJADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GOTEJADOR)
	comprada = true

static func gorjeta_gotejador() -> int:
	return GORJETA_GOTEJADOR if comprada else 0
