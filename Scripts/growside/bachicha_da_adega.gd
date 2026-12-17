class_name BachichaDaAdega
extends RefCounted

const PRECO_BACHICHA := 1822
const GORJETA_BACHICHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BACHICHA)
	comprada = true

static func gorjeta_bachicha() -> int:
	return GORJETA_BACHICHA if comprada else 0
