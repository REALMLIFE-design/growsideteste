class_name TábuaDeFriosDoBar
extends RefCounted

## Fatia 1493: a tábua de frios no balcão do bar apresentava o queijo e a salame da semana e a visita que provava a tábua pedia o vinho da casa pra fechar e cada visita rendia prata

const PRECO_tabuafrios := 3328
const GORJETA_tabuafrios := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tabuafrios)
	comprada = true

static func gorjeta_tabuafrios() -> int:
	return GORJETA_tabuafrios if comprada else 0
