class_name MinhocaDaRifa
extends RefCounted

const PRECO_MINHOCA := 2038
const GORJETA_MINHOCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MINHOCA)
	comprada = true

static func gorjeta_minhoca() -> int:
	return GORJETA_MINHOCA if comprada else 0
