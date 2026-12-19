class_name GarrafaDeAguaDoBar
extends RefCounted

## Fatia 3528: Garrafa de agua, a garrafa de agua no bar guardava a agua fresca da roda.

const PRECO_AGUA := 9191
const GORJETA_AGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AGUA)
	comprada = true

static func gorjeta_agua() -> int:
	return GORJETA_AGUA if comprada else 0
