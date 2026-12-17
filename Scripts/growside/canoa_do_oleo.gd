class_name CanoaDoOleo
extends RefCounted

const PRECO_CANOA := 1591
const GORJETA_CANOA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANOA)
	comprada = true

static func gorjeta_canoa() -> int:
	return GORJETA_CANOA if comprada else 0
