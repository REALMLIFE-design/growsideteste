class_name PedraFirmeDaRifa
extends RefCounted

const PRECO_PEDRA_FIRME := 1999
const GORJETA_PEDRA_FIRME := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PEDRA_FIRME)
	comprada = true

static func gorjeta_pedra_firme() -> int:
	return GORJETA_PEDRA_FIRME if comprada else 0
