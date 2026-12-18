class_name CovaDaMostardaDoQuintal
extends RefCounted

## Fatia 2916: a cova da mostarda do quintal florescia amarela no fim do inverno e a visita que colheu a folha da mostarda da cova levou o refogado picante do almoco e cada visita rendia prata

const PRECO_COVAMOSTARDA := 7597
const GORJETA_COVAMOSTARDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAMOSTARDA)
	comprada = true

static func gorjeta_covamostarda() -> int:
	return GORJETA_COVAMOSTARDA if comprada else 0
