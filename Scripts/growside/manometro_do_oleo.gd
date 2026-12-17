class_name ManometroDoOleo
extends RefCounted

const PRECO_MANOMETRO := 2173
const GORJETA_MANOMETRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MANOMETRO)
	comprada = true

static func gorjeta_manometro() -> int:
	return GORJETA_MANOMETRO if comprada else 0
