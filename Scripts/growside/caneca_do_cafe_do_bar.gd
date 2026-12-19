class_name CanecaDoCafeDoBar
extends RefCounted

## Fatia 3452: Caneca de cafe, a caneca de cafe no bar esquentava as mao da roda e pedia mais um cafe.

const PRECO_CANECA := 9115
const GORJETA_CANECA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANECA)
	comprada = true

static func gorjeta_caneca() -> int:
	return GORJETA_CANECA if comprada else 0
