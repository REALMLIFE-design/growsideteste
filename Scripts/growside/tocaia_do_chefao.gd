class_name TocaiaDoChefao
extends RefCounted

const PRECO_TOCAIA := 1963
const GORJETA_TOCAIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOCAIA)
	comprada = true

static func gorjeta_tocaia() -> int:
	return GORJETA_TOCAIA if comprada else 0
