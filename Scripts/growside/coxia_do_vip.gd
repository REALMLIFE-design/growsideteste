class_name CoxiaDoVip
extends RefCounted

const PRECO_COXIA := 1720
const GORJETA_COXIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COXIA)
	comprada = true

static func gorjeta_coxia() -> int:
	return GORJETA_COXIA if comprada else 0
