class_name SanfonaDoEventos
extends RefCounted

const PRECO_SANFONA := 1723
const GORJETA_SANFONA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SANFONA)
	comprada = true

static func gorjeta_sanfona() -> int:
	return GORJETA_SANFONA if comprada else 0
