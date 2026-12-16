class_name FloreiraDaSede
extends RefCounted

const PRECO_FLOREIRA := 1618
const GORJETA_FLOREIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FLOREIRA)
	comprada = true

static func gorjeta_floreira() -> int:
	return GORJETA_FLOREIRA if comprada else 0
