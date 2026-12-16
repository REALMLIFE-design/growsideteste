class_name BrigadeiroDoBoletim
extends RefCounted

const PRECO_BRIGADEIRO := 1621
const GORJETA_BRIGADEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BRIGADEIRO)
	comprada = true

static func gorjeta_brigadeiro() -> int:
	return GORJETA_BRIGADEIRO if comprada else 0
