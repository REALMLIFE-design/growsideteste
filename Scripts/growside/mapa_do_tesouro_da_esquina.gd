class_name MapaDoTesouroDaEsquina
extends RefCounted

## Fatia 3459: Mapa do tesouro, o mapa do tesouro na esquina guardava o tesouro da vila e chamava pirata de visita.

const PRECO_TESOURO := 9122
const GORJETA_TESOURO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TESOURO)
	comprada = true

static func gorjeta_tesouro() -> int:
	return GORJETA_TESOURO if comprada else 0
