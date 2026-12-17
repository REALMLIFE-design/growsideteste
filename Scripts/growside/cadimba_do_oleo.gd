class_name CadimbaDoOleo
extends RefCounted

const PRECO_CADIMBA := 1906
const GORJETA_CADIMBA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADIMBA)
	comprada = true

static func gorjeta_cadimba() -> int:
	return GORJETA_CADIMBA if comprada else 0
