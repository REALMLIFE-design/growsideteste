class_name FrascoDoOleo
extends RefCounted

const PRECO_FRASCO := 1867
const GORJETA_FRASCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FRASCO)
	comprada = true

static func gorjeta_frasco() -> int:
	return GORJETA_FRASCO if comprada else 0
