class_name CovaDaBeterrabaDoQuintal
extends RefCounted

## Fatia 2846: a cova da beterraba do quintal levava sessenta dias pra colher a raiva vermelha e a visita que puxava a beterraba da cova levava a receita do bolo vermelho da vovo e cada visita rendia prata

const PRECO_COVABETERRABA := 7387
const GORJETA_COVABETERRABA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVABETERRABA)
	comprada = true

static func gorjeta_covabeterraba() -> int:
	return GORJETA_COVABETERRABA if comprada else 0
