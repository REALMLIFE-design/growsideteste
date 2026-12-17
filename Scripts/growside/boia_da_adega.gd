class_name BoiaDaAdega
extends RefCounted

const PRECO_BOIA := 1585
const GORJETA_BOIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOIA)
	comprada = true

static func gorjeta_boia() -> int:
	return GORJETA_BOIA if comprada else 0
