class_name CangalhaDoPonto
extends RefCounted

const PRECO_CANGALHA := 1810
const GORJETA_CANGALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANGALHA)
	comprada = true

static func gorjeta_cangalha() -> int:
	return GORJETA_CANGALHA if comprada else 0
