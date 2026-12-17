class_name CantigaDaRifa
extends RefCounted

const PRECO_CANTIGA := 2110
const GORJETA_CANTIGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANTIGA)
	comprada = true

static func gorjeta_cantiga() -> int:
	return GORJETA_CANTIGA if comprada else 0
