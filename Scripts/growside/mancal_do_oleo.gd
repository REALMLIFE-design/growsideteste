class_name MancalDoOleo
extends RefCounted

const PRECO_MANCAL := 2023
const GORJETA_MANCAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MANCAL)
	comprada = true

static func gorjeta_mancal() -> int:
	return GORJETA_MANCAL if comprada else 0
