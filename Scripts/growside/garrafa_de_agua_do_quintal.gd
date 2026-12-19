class_name GarrafaDeAguaDoQuintal
extends RefCounted

## Fatia 3538: Garrafa de agua, a garrafa de agua no quintal guardava a agua fresca da casa e refrescava a visita.

const PRECO_AGUA := 9201
const GORJETA_AGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AGUA)
	comprada = true

static func gorjeta_agua() -> int:
	return GORJETA_AGUA if comprada else 0
