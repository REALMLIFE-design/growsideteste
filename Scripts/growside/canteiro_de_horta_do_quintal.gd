class_name CanteiroDeHortaDoQuintal
extends RefCounted

## Fatia 2146: o canteiro de horta do quintal brotava o tempero da semana na terra de sempre e cada visita rendia prata

const PRECO_CANTEHORTA := 5287
const GORJETA_CANTEHORTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANTEHORTA)
	comprada = true

static func gorjeta_cantehorta() -> int:
	return GORJETA_CANTEHORTA if comprada else 0
