class_name JabuticabeiraDoQuintal
extends RefCounted

const PRECO_JABUTICABA := 2047
const GORJETA_JABUTICABA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JABUTICABA)
	comprada = true

static func gorjeta_jabuticaba() -> int:
	return GORJETA_JABUTICABA if comprada else 0
