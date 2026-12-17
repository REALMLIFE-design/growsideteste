class_name MartelinhoDaSede
extends RefCounted

const PRECO_MARTELINHO := 2488
const GORJETA_MARTELINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MARTELINHO)
	comprada = true

static func gorjeta_sede() -> int:
	return GORJETA_MARTELINHO if comprada else 0
