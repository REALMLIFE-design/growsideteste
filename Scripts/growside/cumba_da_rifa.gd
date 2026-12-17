class_name CumbaDaRifa
extends RefCounted

const PRECO_CUMBA := 1645
const GORJETA_CUMBA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUMBA)
	comprada = true

static func gorjeta_cumba() -> int:
	return GORJETA_CUMBA if comprada else 0
