class_name VarandaoDaSede
extends RefCounted

const PRECO_VARANDAO := 2338
const GORJETA_VARANDAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VARANDAO)
	comprada = true

static func gorjeta_varandao() -> int:
	return GORJETA_VARANDAO if comprada else 0
