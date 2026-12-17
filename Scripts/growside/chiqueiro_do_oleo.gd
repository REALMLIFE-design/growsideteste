class_name ChiqueiroDoOleo
extends RefCounted

const PRECO_CHIQUEIRO := 1750
const GORJETA_CHIQUEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHIQUEIRO)
	comprada = true

static func gorjeta_chiqueiro() -> int:
	return GORJETA_CHIQUEIRO if comprada else 0
