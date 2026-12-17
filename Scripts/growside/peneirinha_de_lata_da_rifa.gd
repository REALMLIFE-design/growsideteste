class_name PeneirinhaDeLataDaRifa
extends RefCounted

const PRECO_PENEIRINHA_DE_LATA := 2326
const GORJETA_PENEIRINHA_DE_LATA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRINHA_DE_LATA)
	comprada = true

static func gorjeta_peneirinha_de_lata() -> int:
	return GORJETA_PENEIRINHA_DE_LATA if comprada else 0
