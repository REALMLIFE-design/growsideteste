class_name CachacaDaAdega
extends RefCounted

const PRECO_CACHACA := 1939
const GORJETA_CACHACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CACHACA)
	comprada = true

static func gorjeta_cachaca() -> int:
	return GORJETA_CACHACA if comprada else 0
