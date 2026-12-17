class_name VargueiroDoBoletim
extends RefCounted

const PRECO_VARGUEIRO := 1780
const GORJETA_VARGUEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VARGUEIRO)
	comprada = true

static func gorjeta_vargueiro() -> int:
	return GORJETA_VARGUEIRO if comprada else 0