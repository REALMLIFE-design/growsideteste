class_name BalsaDePedraDaAdega
extends RefCounted

## Fatia 2040: a balsa de pedra da adega segurou as garrafas do porão com a pedra fria de sempre e o fregues que escolheu a garrafa na balsa de pedra da adega e cada visita rendia prata

const PRECO_BALSAPEDRA := 4969
const GORJETA_BALSAPEDRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALSAPEDRA)
	comprada = true

static func gorjeta_balsapedra() -> int:
	return GORJETA_BALSAPEDRA if comprada else 0
