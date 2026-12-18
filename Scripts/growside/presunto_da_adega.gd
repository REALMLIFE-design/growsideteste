class_name PresuntoDaAdega
extends RefCounted

## Fatia 1800: o presunto da adega pendurava fatiado na sala do fundo e o fregues que provava o presunto da adega pedia a taça da casa junto e cada visita rendia prata

const PRECO_presunto := 4249
const GORJETA_presunto := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_presunto)
	comprada = true

static func gorjeta_presunto() -> int:
	return GORJETA_presunto if comprada else 0
