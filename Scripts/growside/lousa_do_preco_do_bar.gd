class_name LousaDoPrecoDoBar
extends RefCounted

## Fatia 2848: a lousa do preco do bar pendurava atras do balcao com o giz do mes e a visita que conferia o preco na lousa sabia a dose do dia de cabeça e cada visita rendia prata

const PRECO_LOUSAPRECO := 7393
const GORJETA_LOUSAPRECO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LOUSAPRECO)
	comprada = true

static func gorjeta_lousapreco() -> int:
	return GORJETA_LOUSAPRECO if comprada else 0
