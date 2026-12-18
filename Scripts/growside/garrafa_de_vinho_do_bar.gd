class_name GarrafaDeVinhoDoBar
extends RefCounted

## Fatia 2728: a garrafa de vinho do bar guardava a reserva do fim de semana e a visita que pedia a taça da garrafa ficava para a sobremesa da prosa e cada visita rendia prata

const PRECO_GARRAFAVINHO := 7033
const GORJETA_GARRAFAVINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFAVINHO)
	comprada = true

static func gorjeta_garrafavinho() -> int:
	return GORJETA_GARRAFAVINHO if comprada else 0
