class_name TropaDoEventos
extends RefCounted

const PRECO_TROPA := 1801
const GORJETA_TROPA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TROPA)
	comprada = true

static func gorjeta_tropa() -> int:
	return GORJETA_TROPA if comprada else 0
