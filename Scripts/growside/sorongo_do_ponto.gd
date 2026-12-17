class_name SorongoDoPonto
extends RefCounted

const PRECO_SORONGO := 1888
const GORJETA_SORONGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SORONGO)
	comprada = true

static func gorjeta_sorongo() -> int:
	return GORJETA_SORONGO if comprada else 0
