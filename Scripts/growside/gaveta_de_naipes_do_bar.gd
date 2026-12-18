class_name GavetaDeNaipesDoBar
extends RefCounted

## Fatia 1358: a gaveta de naipes no canto do bar guardava o baralho de todas as rodadas e a visita que embaralhava o baralho na mão chamava a mesa pro truco e cada visita rendia prata

const PRECO_NAIPES := 2923
const GORJETA_NAIPES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_NAIPES)
	comprada = true

static func gorjeta_naipes() -> int:
	return GORJETA_NAIPES if comprada else 0
