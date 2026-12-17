class_name BanderilhaDaPlaca
extends RefCounted

const PRECO_BANDERILHA := 1903
const GORJETA_BANDERILHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDERILHA)
	comprada = true

static func gorjeta_banderilha() -> int:
	return GORJETA_BANDERILHA if comprada else 0
