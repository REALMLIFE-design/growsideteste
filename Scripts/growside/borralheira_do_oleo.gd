class_name BorralheiraDoOleo
extends RefCounted

const PRECO_BORRALHEIRA := 1828
const GORJETA_BORRALHEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BORRALHEIRA)
	comprada = true

static func gorjeta_borralheira() -> int:
	return GORJETA_BORRALHEIRA if comprada else 0
