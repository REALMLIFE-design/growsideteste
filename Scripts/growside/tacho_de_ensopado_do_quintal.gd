class_name TachoDeEnsopadoDoQuintal
extends RefCounted

## Fatia 3688: Tacho de Ensopado do Quintal, O tacho de ensopado do quintal cozinhava o prato da roda de sabado..

const PRECO_ENSOPADO := 9351
const GORJETA_ENSOPADO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ENSOPADO)
	comprada = true

static func gorjeta_ensopado() -> int:
	return GORJETA_ENSOPADO if comprada else 0
