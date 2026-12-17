class_name PregaoDaPlaca
extends RefCounted

const PRECO_PREGAO := 2056
const GORJETA_PREGAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PREGAO)
	comprada = true

static func gorjeta_pregao() -> int:
	return GORJETA_PREGAO if comprada else 0
