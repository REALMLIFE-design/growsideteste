class_name PaliteiroDoVip
extends RefCounted

const PRECO_PALITEIRO := 2143
const GORJETA_PALITEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALITEIRO)
	comprada = true

static func gorjeta_paliteiro() -> int:
	return GORJETA_PALITEIRO if comprada else 0
