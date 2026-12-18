class_name ItinerarioDeOnibusDaEsquina
extends RefCounted

## Fatia 2249: itinerario de onibus que trazia gente de longe e cada visita rendia prata

const PRECO_ITINERARIO := 5596
const GORJETA_ITINERARIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ITINERARIO)
	comprada = true

static func gorjeta_itinerario() -> int:
	return GORJETA_ITINERARIO if comprada else 0
