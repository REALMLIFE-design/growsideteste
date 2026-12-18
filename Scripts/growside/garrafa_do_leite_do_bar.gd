class_name GarrafaDoLeiteDoBar
extends RefCounted

## Fatia 3003: a garrafa do leite do bar de vidro branco esperava o café do fregues da manha na geladeira e a visita que pediu com a garrafa do leite inteira tomou o café mais cremoso da semana e cada visita rendia prata

const PRECO_GARRAFLEITE := 7858
const GORJETA_GARRAFLEITE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFLEITE)
	comprada = true

static func gorjeta_garrafleite() -> int:
	return GORJETA_GARRAFLEITE if comprada else 0
