class_name CovaDoBertalhaDoQuintal
extends RefCounted

## Fatia 2966: a cova do bertalha do quintal subia na cerca do vizinho sem pedir licenca e a visita que colheu o bertalha da cova levou o refogado da semana e cada visita rendia prata

const PRECO_COVABERTALHA := 7747
const GORJETA_COVABERTALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVABERTALHA)
	comprada = true

static func gorjeta_covabertalha() -> int:
	return GORJETA_COVABERTALHA if comprada else 0
