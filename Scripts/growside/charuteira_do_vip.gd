class_name CharuteiraDoVip
extends RefCounted

const PRECO_CHARUTEIRA := 2182
const GORJETA_CHARUTEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHARUTEIRA)
	comprada = true

static func gorjeta_charuteira() -> int:
	return GORJETA_CHARUTEIRA if comprada else 0
