class_name RubricaDoBoletim
extends RefCounted

const PRECO_RUBRICA := 2089
const GORJETA_RUBRICA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RUBRICA)
	comprada = true

static func gorjeta_rubrica() -> int:
	return GORJETA_RUBRICA if comprada else 0
