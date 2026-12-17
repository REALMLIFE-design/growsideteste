class_name SaleiroDoPonto
extends RefCounted

const PRECO_SALEIRO := 2233
const GORJETA_SALEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SALEIRO)
	comprada = true

static func gorjeta_saleiro() -> int:
	return GORJETA_SALEIRO if comprada else 0
