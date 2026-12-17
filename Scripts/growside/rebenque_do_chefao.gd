class_name RebenqueDoChefao
extends RefCounted

const PRECO_REBENQUE := 1807
const GORJETA_REBENQUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REBENQUE)
	comprada = true

static func gorjeta_rebenque() -> int:
	return GORJETA_REBENQUE if comprada else 0
