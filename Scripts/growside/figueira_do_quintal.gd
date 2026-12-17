class_name FigueiraDoQuintal
extends RefCounted

const PRECO_FIGUEIRA := 2374
const GORJETA_FIGUEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FIGUEIRA)
	comprada = true

static func gorjeta_figueira() -> int:
	return GORJETA_FIGUEIRA if comprada else 0
