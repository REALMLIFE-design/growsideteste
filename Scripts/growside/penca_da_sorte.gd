class_name PencaDaSorte
extends RefCounted

const PRECO_PENCA := 1678
const GORJETA_PENCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENCA)
	comprada = true

static func gorjeta_penca() -> int:
	return GORJETA_PENCA if comprada else 0
