class_name GalhinhoDoJambeiroDoQuintal
extends RefCounted

## Fatia 2801: o galhinho do jambeiro do quintal pendurava o balancinho do neto no galho baixo e a visita que empurrava o balancinho do galhinho ouvia a risada da tarde e cada visita rendia prata

const PRECO_GALHINHO := 7252
const GORJETA_GALHINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GALHINHO)
	comprada = true

static func gorjeta_galhinho() -> int:
	return GORJETA_GALHINHO if comprada else 0
