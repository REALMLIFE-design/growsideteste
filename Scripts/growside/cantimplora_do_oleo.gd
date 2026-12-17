class_name CantimploraDoOleo
extends RefCounted

const PRECO_CANTIMPLORA := 1711
const GORJETA_CANTIMPLORA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANTIMPLORA)
	comprada = true

static func gorjeta_cantimplora() -> int:
	return GORJETA_CANTIMPLORA if comprada else 0
