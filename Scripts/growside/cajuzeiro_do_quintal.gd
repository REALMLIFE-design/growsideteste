class_name CajuzeiroDoQuintal
extends RefCounted

const PRECO_CAJUZEIRO := 2335
const GORJETA_CAJUZEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAJUZEIRO)
	comprada = true

static func gorjeta_cajuzeiro() -> int:
	return GORJETA_CAJUZEIRO if comprada else 0
