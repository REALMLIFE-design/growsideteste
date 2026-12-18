class_name CardapioDaLousaDoBar
extends RefCounted

## Fatia 2743: o cardapio da lousa do bar mudava com o giz do dia e a visita que apontava o almoço na lousa levava a dica do dia do cozinheiro e cada visita rendia prata

const PRECO_CARDAPIO := 7078
const GORJETA_CARDAPIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARDAPIO)
	comprada = true

static func gorjeta_cardapio() -> int:
	return GORJETA_CARDAPIO if comprada else 0
