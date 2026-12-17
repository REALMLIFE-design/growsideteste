class_name BexigaDoEventos
extends RefCounted

const PRECO_BEXIGA := 2146
const GORJETA_BEXIGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BEXIGA)
	comprada = true

static func gorjeta_bexiga() -> int:
	return GORJETA_BEXIGA if comprada else 0
