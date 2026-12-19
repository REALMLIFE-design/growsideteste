class_name CacarolaDoQuintal
extends RefCounted

## Fatia 3678: Cacarola do Quintal, A cacarola do quintal cozinhava o ensopado da roda de domingo..

const PRECO_COZINHA := 9341
const GORJETA_COZINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COZINHA)
	comprada = true

static func gorjeta_cozinha() -> int:
	return GORJETA_COZINHA if comprada else 0
