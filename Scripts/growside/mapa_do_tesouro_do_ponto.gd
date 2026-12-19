class_name MapaDoTesouroDoPonto
extends RefCounted

## Fatia 3549: Mapa do tesouro, o mapa do tesouro no ponto guardava o tesouro da vila e chamava pirata de visita.

const PRECO_TESOURO := 9212
const GORJETA_TESOURO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TESOURO)
	comprada = true

static func gorjeta_tesouro() -> int:
	return GORJETA_TESOURO if comprada else 0
