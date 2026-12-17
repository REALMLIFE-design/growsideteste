class_name CacetinhoDoVip
extends RefCounted

const PRECO_CACETINHO := 2359
const GORJETA_CACETINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CACETINHO)
	comprada = true

static func gorjeta_cacetinho() -> int:
	return GORJETA_CACETINHO if comprada else 0
