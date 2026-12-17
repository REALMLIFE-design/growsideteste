class_name PinheiraDoQuintal
extends RefCounted

const PRECO_PINHEIRA := 2296
const GORJETA_PINHEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PINHEIRA)
	comprada = true

static func gorjeta_pinheira() -> int:
	return GORJETA_PINHEIRA if comprada else 0
