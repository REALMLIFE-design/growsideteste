class_name CumeeiraDaPlaca
extends RefCounted

const PRECO_CUMEEIRA := 2239
const GORJETA_CUMEEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUMEEIRA)
	comprada = true

static func gorjeta_cumeeira() -> int:
	return GORJETA_CUMEEIRA if comprada else 0
