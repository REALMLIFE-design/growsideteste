class_name AlpendreDaSede
extends RefCounted

const PRECO_ALPENDRE := 1972
const GORJETA_ALPENDRE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ALPENDRE)
	comprada = true

static func gorjeta_alpendre() -> int:
	return GORJETA_ALPENDRE if comprada else 0
