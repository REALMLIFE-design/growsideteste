class_name GarrafaDeFumoDoBar
extends RefCounted

## Fatia 2308: garrafa de fumo que rodava na mesa de baralho e cada visita rendia prata

const PRECO_GARRAFUMO := 5773
const GORJETA_GARRAFUMO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFUMO)
	comprada = true

static func gorjeta_garrafumo() -> int:
	return GORJETA_GARRAFUMO if comprada else 0
