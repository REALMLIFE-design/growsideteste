class_name SolarDoPonto
extends RefCounted

const PRECO_SOLAR := 2293
const GORJETA_SOLAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SOLAR)
	comprada = true

static func gorjeta_solar() -> int:
	return GORJETA_SOLAR if comprada else 0
