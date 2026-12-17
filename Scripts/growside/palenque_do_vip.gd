class_name PalenqueDoVip
extends RefCounted

const PRECO_PALENQUE := 1798
const GORJETA_PALENQUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALENQUE)
	comprada = true

static func gorjeta_palenque() -> int:
	return GORJETA_PALENQUE if comprada else 0
