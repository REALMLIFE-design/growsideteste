class_name FosforoDaEsquina
extends RefCounted

const PRECO_FOSFORO := 2542
const GORJETA_FOSFORO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FOSFORO)
	comprada = true

static func gorjeta_fosforo() -> int:
	return GORJETA_FOSFORO if comprada else 0
