class_name SururuDoQuintal
extends RefCounted

const PRECO_SURURU := 1537
const GORJETA_SURURU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SURURU)
	comprada = true

static func gorjeta_sururu() -> int:
	return GORJETA_SURURU if comprada else 0
