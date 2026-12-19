class_name SaboneteDeChoaoDoBar
extends RefCounted

## Fatia 3531: Sabonete de choao, o sabonete de choao no bar lavava as mao da roda e cheirava bar limpo.

const PRECO_SABONETE := 9194
const GORJETA_SABONETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SABONETE)
	comprada = true

static func gorjeta_sabonete() -> int:
	return GORJETA_SABONETE if comprada else 0
