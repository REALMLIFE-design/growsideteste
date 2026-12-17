class_name ColherDePauDoOleo
extends RefCounted

const PRECO_COLHER_DE_PAU := 2350
const GORJETA_COLHER_DE_PAU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLHER_DE_PAU)
	comprada = true

static func gorjeta_colher_de_pau() -> int:
	return GORJETA_COLHER_DE_PAU if comprada else 0
