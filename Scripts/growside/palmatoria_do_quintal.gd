class_name PalmatoriaDoQuintal
extends RefCounted

const PRECO_PALMATORIA := 2485
const GORJETA_PALMATORIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALMATORIA)
	comprada = true

static func gorjeta_quintal() -> int:
	return GORJETA_PALMATORIA if comprada else 0
