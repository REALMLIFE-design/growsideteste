class_name MarfimDoPonto
extends RefCounted

const PRECO_MARFIM := 1966
const GORJETA_MARFIM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MARFIM)
	comprada = true

static func gorjeta_marfim() -> int:
	return GORJETA_MARFIM if comprada else 0
