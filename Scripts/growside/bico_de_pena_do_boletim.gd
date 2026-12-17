class_name BicoDePenaDoBoletim
extends RefCounted

const PRECO_BICO_DE_PENA := 2014
const GORJETA_BICO_DE_PENA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BICO_DE_PENA)
	comprada = true

static func gorjeta_bico_de_pena() -> int:
	return GORJETA_BICO_DE_PENA if comprada else 0
