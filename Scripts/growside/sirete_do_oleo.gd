class_name SireteDoOleo
extends RefCounted

const PRECO_SIRETE := 1630
const GORJETA_SIRETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SIRETE)
	comprada = true

static func gorjeta_sirete() -> int:
	return GORJETA_SIRETE if comprada else 0
