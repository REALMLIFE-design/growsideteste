class_name CopoRasoDaAdega
extends RefCounted

const PRECO_COPO_RASO := 1624
const GORJETA_COPO_RASO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COPO_RASO)
	comprada = true

static func gorjeta_copo_raso() -> int:
	return GORJETA_COPO_RASO if comprada else 0
