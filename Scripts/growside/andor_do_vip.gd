class_name AndorDoVip
extends RefCounted

const PRECO_ANDOR := 1681
const GORJETA_ANDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ANDOR)
	comprada = true

static func gorjeta_andor() -> int:
	return GORJETA_ANDOR if comprada else 0
