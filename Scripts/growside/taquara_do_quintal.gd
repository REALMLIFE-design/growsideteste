class_name TaquaraDoQuintal
extends RefCounted

const PRECO_TAQUARA := 1891
const GORJETA_TAQUARA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAQUARA)
	comprada = true

static func gorjeta_taquara() -> int:
	return GORJETA_TAQUARA if comprada else 0
