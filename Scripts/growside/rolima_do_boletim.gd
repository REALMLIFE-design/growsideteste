class_name RolimaDoBoletim
extends RefCounted

const PRECO_ROLIMA := 1741
const GORJETA_ROLIMA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLIMA)
	comprada = true

static func gorjeta_rolima() -> int:
	return GORJETA_ROLIMA if comprada else 0
