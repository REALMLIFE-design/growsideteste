class_name JambeiroDoQuintal
extends RefCounted

## Fatia 1721: o jambeiro do quintal ruborizava o canteiro da cerca viva no verão e a visita que provava do jambeiro do quintal pedia a muda da fruta e cada visita rendia prata

const PRECO_jambeiro := 4012
const GORJETA_jambeiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_jambeiro)
	comprada = true

static func gorjeta_jambeiro() -> int:
	return GORJETA_jambeiro if comprada else 0
