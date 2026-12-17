class_name CuspideiraDaSorte
extends RefCounted

const PRECO_CUSPIDEIRA := 1834
const GORJETA_CUSPIDEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUSPIDEIRA)
	comprada = true

static func gorjeta_cuspideira() -> int:
	return GORJETA_CUSPIDEIRA if comprada else 0
