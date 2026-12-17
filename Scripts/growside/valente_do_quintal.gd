class_name ValenteDoQuintal
extends RefCounted

const PRECO_VALENTE := 1735
const GORJETA_VALENTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VALENTE)
	comprada = true

static func gorjeta_valente() -> int:
	return GORJETA_VALENTE if comprada else 0
