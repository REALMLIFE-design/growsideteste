class_name AlgibeiraDaRifa
extends RefCounted

const PRECO_ALGIBEIRA := 1687
const GORJETA_ALGIBEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ALGIBEIRA)
	comprada = true

static func gorjeta_algibeira() -> int:
	return GORJETA_ALGIBEIRA if comprada else 0
