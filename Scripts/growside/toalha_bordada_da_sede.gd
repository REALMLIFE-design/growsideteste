class_name ToalhaBordadaDaSede
extends RefCounted

const PRECO_TOALHA_BORDADA := 2086
const GORJETA_TOALHA_BORDADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOALHA_BORDADA)
	comprada = true

static func gorjeta_toalha_bordada() -> int:
	return GORJETA_TOALHA_BORDADA if comprada else 0
