class_name BatedorDaSorte
extends RefCounted

const PRECO_BATEDOR := 2317
const GORJETA_BATEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BATEDOR)
	comprada = true

static func gorjeta_batedor() -> int:
	return GORJETA_BATEDOR if comprada else 0
