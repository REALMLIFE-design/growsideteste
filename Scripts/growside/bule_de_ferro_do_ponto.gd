class_name BuleDeFerroDoPonto
extends RefCounted

const PRECO_BULE_DE_FERRO := 2005
const GORJETA_BULE_DE_FERRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BULE_DE_FERRO)
	comprada = true

static func gorjeta_bule_de_ferro() -> int:
	return GORJETA_BULE_DE_FERRO if comprada else 0
