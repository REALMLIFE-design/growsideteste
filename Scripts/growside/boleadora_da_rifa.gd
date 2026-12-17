class_name BoleadoraDaRifa
extends RefCounted

const PRECO_BOLEADORA := 1882
const GORJETA_BOLEADORA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOLEADORA)
	comprada = true

static func gorjeta_boleadora() -> int:
	return GORJETA_BOLEADORA if comprada else 0
