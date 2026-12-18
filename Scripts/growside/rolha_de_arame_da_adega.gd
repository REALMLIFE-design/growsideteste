class_name RolhaDeArameDaAdega
extends RefCounted

## Fatia 1725: a rolha de arame da adega selava o espumante da festa na prateleira do fundo e o fregues que arrancava a rolha de arame da adega abria o motivo do brinde e cada visita rendia prata

const PRECO_rolhaarame := 4024
const GORJETA_rolhaarame := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_rolhaarame)
	comprada = true

static func gorjeta_rolhaarame() -> int:
	return GORJETA_rolhaarame if comprada else 0
