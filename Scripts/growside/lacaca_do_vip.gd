class_name LacacaDoVip
extends RefCounted

const PRECO_LACACA := 1915
const GORJETA_LACACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LACACA)
	comprada = true

static func gorjeta_lacaca() -> int:
	return GORJETA_LACACA if comprada else 0
