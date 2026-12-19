class_name JarroDeSumoDoBar
extends RefCounted

## Fatia 3605: Jarro de Sumo do Bar, O jarro de sumo do bar gelava a bebida natural da visita no balcao..

const PRECO_SUMO := 9268
const GORJETA_SUMO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SUMO)
	comprada = true

static func gorjeta_sumo() -> int:
	return GORJETA_SUMO if comprada else 0
