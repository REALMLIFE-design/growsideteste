class_name LacreDoBoletim
extends RefCounted

const PRECO_LACRE := 1936
const GORJETA_LACRE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LACRE)
	comprada = true

static func gorjeta_lacre() -> int:
	return GORJETA_LACRE if comprada else 0
