class_name ColunaDeLataDoBoletim
extends RefCounted

const PRECO_COLUNA_DE_LATA := 2302
const GORJETA_COLUNA_DE_LATA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLUNA_DE_LATA)
	comprada = true

static func gorjeta_coluna_de_lata() -> int:
	return GORJETA_COLUNA_DE_LATA if comprada else 0
