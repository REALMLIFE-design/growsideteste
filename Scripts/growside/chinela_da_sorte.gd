class_name ChinelaDaSorte
extends RefCounted

const PRECO_CHINELA := 1951
const GORJETA_CHINELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHINELA)
	comprada = true

static func gorjeta_chinela() -> int:
	return GORJETA_CHINELA if comprada else 0
