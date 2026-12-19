class_name SaboneteDoChoaoDoQuintal
extends RefCounted

## Fatia 3481: Sabonete do choao, o sabonete no choao do quintal lavava as mao da visita e cheirava casa limpa.

const PRECO_SABONETE := 9144
const GORJETA_SABONETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SABONETE)
	comprada = true

static func gorjeta_sabonete() -> int:
	return GORJETA_SABONETE if comprada else 0
