class_name SaleteDoPonto
extends RefCounted

const PRECO_SALETE := 2371
const GORJETA_SALETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SALETE)
	comprada = true

static func gorjeta_salete() -> int:
	return GORJETA_SALETE if comprada else 0
