class_name RezendeDoQuintal
extends RefCounted

const PRECO_REZENDE := 1774
const GORJETA_REZENDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REZENDE)
	comprada = true

static func gorjeta_rezende() -> int:
	return GORJETA_REZENDE if comprada else 0