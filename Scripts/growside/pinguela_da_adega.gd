class_name PinguelaDaAdega
extends RefCounted

const PRECO_PINGUELA := 1900
const GORJETA_PINGUELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PINGUELA)
	comprada = true

static func gorjeta_pinguela() -> int:
	return GORJETA_PINGUELA if comprada else 0
