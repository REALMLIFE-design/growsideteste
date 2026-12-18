class_name CovaDaSerralhaNovaDoQuintal
extends RefCounted

## Fatia 3026: a cova da serralha nova do quintal nasceu no canteiro que ninguém plantou e a visita que colheu a serralha nova da cova levou o refogado da sorte da semana e cada visita rendia prata

const PRECO_COVASERRALHANOVA := 7927
const GORJETA_COVASERRALHANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVASERRALHANOVA)
	comprada = true

static func gorjeta_covaserralhanova() -> int:
	return GORJETA_COVASERRALHANOVA if comprada else 0
