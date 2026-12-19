class_name CovaDaFavaDoQuintal
extends RefCounted

## Fatia 2936: a cova da fava do quintal abria a vagem no sol da manha e a visita que descascou a fava da cova levou o refogado da semana pro almoço e cada visita rendia prata

const PRECO_COVAFAVA := 7657
const GORJETA_COVAFAVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAFAVA)
	comprada = true

static func gorjeta_covafava() -> int:
	return GORJETA_COVAFAVA if comprada else 0
