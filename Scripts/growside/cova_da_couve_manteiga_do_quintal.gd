class_name CovaDaCouveManteigaDoQuintal
extends RefCounted

## Fatia 2971: a cova da couve manteiga do quintal rendia a folha do refogado do domingo e a visita que colheu a couve manteiga da cova levou a couve fatiada fina da vovo e cada visita rendia prata

const PRECO_COVACOUVEMENTEIGA := 7762
const GORJETA_COVACOUVEMENTEIGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACOUVEMENTEIGA)
	comprada = true

static func gorjeta_covacouvementeiga() -> int:
	return GORJETA_COVACOUVEMENTEIGA if comprada else 0
