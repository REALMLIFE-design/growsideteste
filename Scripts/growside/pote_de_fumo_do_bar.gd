class_name PoteDeFumoDoBar
extends RefCounted

## Fatia 2603: pote de fumo de cachimbo herdado no balcao do bar

const PRECO_POTEDEUMO := 6658
const GORJETA_POTEDEUMO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POTEDEUMO)
	comprada = true

static func gorjeta_potedeumo() -> int:
	return GORJETA_POTEDEUMO if comprada else 0
