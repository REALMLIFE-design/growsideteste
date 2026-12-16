class_name FlechaDaPlaca
extends RefCounted

const PRECO_FLECHA := 1669
const GORJETA_FLECHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FLECHA)
	comprada = true

static func gorjeta_flecha() -> int:
	return GORJETA_FLECHA if comprada else 0
