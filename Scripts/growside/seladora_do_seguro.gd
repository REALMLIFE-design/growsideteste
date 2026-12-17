class_name SeladoraDoSeguro
extends RefCounted

const PRECO_SELADORA := 2425
const GORJETA_SELADORA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SELADORA)
	comprada = true

static func gorjeta_seguro() -> int:
	return GORJETA_SELADORA if comprada else 0
