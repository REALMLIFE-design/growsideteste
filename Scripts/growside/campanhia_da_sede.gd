class_name CampanhiaDaSede
extends RefCounted

const PRECO_CAMPANHIA := 2161
const GORJETA_CAMPANHIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAMPANHIA)
	comprada = true

static func gorjeta_campanhia() -> int:
	return GORJETA_CAMPANHIA if comprada else 0
