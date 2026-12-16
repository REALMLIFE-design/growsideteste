class_name PifanoDoBoletim
extends RefCounted

const PRECO_PIFANO := 1543
const GORJETA_PIFANO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIFANO)
	comprada = true

static func gorjeta_pifano() -> int:
	return GORJETA_PIFANO if comprada else 0
