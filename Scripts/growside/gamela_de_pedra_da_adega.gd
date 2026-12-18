class_name GamelaDePedraDaAdega
extends RefCounted

## Fatia 1470: a gamela de pedra no fundo da adega mantinha a água fria do poço e a visita que mergulhava a garrafa na gamela servia a gelada do próprio poço e cada visita rendia prata

const PRECO_gamelapedra := 3259
const GORJETA_gamelapedra := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gamelapedra)
	comprada = true

static func gorjeta_gamelapedra() -> int:
	return GORJETA_gamelapedra if comprada else 0
