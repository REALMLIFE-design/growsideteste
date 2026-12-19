class_name MapaDoTesouroDoBar
extends RefCounted

## Fatia 3559: Mapa do tesouro, o mapa do tesouro no bar guardava o tesouro da roda e chamava pirata de visita.

const PRECO_TESOURO := 9222
const GORJETA_TESOURO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TESOURO)
	comprada = true

static func gorjeta_tesouro() -> int:
	return GORJETA_TESOURO if comprada else 0
