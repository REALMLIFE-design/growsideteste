class_name VitrolaDaSede
extends RefCounted

const PRECO_VITROLA := 2011
const GORJETA_VITROLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VITROLA)
	comprada = true

static func gorjeta_vitrola() -> int:
	return GORJETA_VITROLA if comprada else 0
