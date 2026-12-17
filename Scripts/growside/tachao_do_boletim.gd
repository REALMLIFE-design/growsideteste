class_name TachaoDoBoletim
extends RefCounted

const PRECO_TACHAO := 2341
const GORJETA_TACHAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TACHAO)
	comprada = true

static func gorjeta_tachao() -> int:
	return GORJETA_TACHAO if comprada else 0
