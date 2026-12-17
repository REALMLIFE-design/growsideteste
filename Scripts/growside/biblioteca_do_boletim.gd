class_name BibliotecaDoBoletim
extends RefCounted

const PRECO_BIBLIOTECA := 1663
const GORJETA_BIBLIOTECA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BIBLIOTECA)
	comprada = true

static func gorjeta_biblioteca() -> int:
	return GORJETA_BIBLIOTECA if comprada else 0
