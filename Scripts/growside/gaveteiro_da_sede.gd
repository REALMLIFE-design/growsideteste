class_name GaveteiroDaSede
extends RefCounted

const PRECO_GAVETEIRO := 1657
const GORJETA_GAVETEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAVETEIRO)
	comprada = true

static func gorjeta_gaveteiro() -> int:
	return GORJETA_GAVETEIRO if comprada else 0
