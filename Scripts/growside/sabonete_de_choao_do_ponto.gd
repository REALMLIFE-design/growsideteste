class_name SaboneteDeChoaoDoPonto
extends RefCounted

## Fatia 3552: Sabonete de choao, o sabonete de choao no ponto lavava as mao da visita e cheirava casa limpa.

const PRECO_SABONETE := 9215
const GORJETA_SABONETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SABONETE)
	comprada = true

static func gorjeta_sabonete() -> int:
	return GORJETA_SABONETE if comprada else 0
