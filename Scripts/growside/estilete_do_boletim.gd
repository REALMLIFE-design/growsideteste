class_name EstileteDoBoletim
extends RefCounted

const PRECO_ESTILETE := 2053
const GORJETA_ESTILETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTILETE)
	comprada = true

static func gorjeta_estilete() -> int:
	return GORJETA_ESTILETE if comprada else 0
