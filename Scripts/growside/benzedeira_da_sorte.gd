class_name BenzedeiraDaSorte
extends RefCounted

const PRECO_BENZEDeira := 1717
const GORJETA_BENZEDeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BENZEDeira)
	comprada = true

static func gorjeta_benzedeira() -> int:
	return GORJETA_BENZEDeira if comprada else 0
