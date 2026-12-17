class_name CaceteDoChefao
extends RefCounted

const PRECO_CACETE := 2077
const GORJETA_CACETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CACETE)
	comprada = true

static func gorjeta_cacete() -> int:
	return GORJETA_CACETE if comprada else 0
