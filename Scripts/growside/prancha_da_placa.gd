class_name PranchaDaPlaca
extends RefCounted

const PRECO_PRANCHA := 1942
const GORJETA_PRANCHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRANCHA)
	comprada = true

static func gorjeta_prancha() -> int:
	return GORJETA_PRANCHA if comprada else 0
