class_name ChuchueiraDoQuintal
extends RefCounted

## Fatia 1456: a chuchueira no varal do quintal dava o chuchu da semana e a visita que olhava a trepadeira cheia de chuchu pedia a sopa da dona da casa e cada visita rendia prata

const PRECO_chuchueira := 3217
const GORJETA_chuchueira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chuchueira)
	comprada = true

static func gorjeta_chuchueira() -> int:
	return GORJETA_chuchueira if comprada else 0
