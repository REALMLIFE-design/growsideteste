class_name CuiaDeAmendoimDoQuintal
extends RefCounted

## Fatia 2491: A cuia de amendoim do quintal, que circula na varanda quando chega visita e nunca volta com amendoim sobrando.

const PRECO_cuiamendo := 6322
const GORJETA_cuiamendo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cuiamendo)
	comprada = true

static func gorjeta_cuiamendo() -> int:
	return GORJETA_cuiamendo if comprada else 0
