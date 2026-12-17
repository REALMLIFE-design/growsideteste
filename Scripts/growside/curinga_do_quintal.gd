class_name CuringaDoQuintal
extends RefCounted

const PRECO_CURINGA := 1852
const GORJETA_CURINGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CURINGA)
	comprada = true

static func gorjeta_curinga() -> int:
	return GORJETA_CURINGA if comprada else 0
