class_name EsporaoDaPlaca
extends RefCounted

const PRECO_ESPORAO := 1864
const GORJETA_ESPORAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPORAO)
	comprada = true

static func gorjeta_esporao() -> int:
	return GORJETA_ESPORAO if comprada else 0
