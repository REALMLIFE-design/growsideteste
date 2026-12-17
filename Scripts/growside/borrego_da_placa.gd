class_name BorregoDaPlaca
extends RefCounted

const PRECO_BORREGO := 1825
const GORJETA_BORREGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BORREGO)
	comprada = true

static func gorjeta_borrego() -> int:
	return GORJETA_BORREGO if comprada else 0
