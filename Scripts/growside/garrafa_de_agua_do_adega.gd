class_name GarrafaDeAguaDoAdega
extends RefCounted

## Fatia 3508: Garrafa de agua, a garrafa de agua na adega guardava a agua fresca da roda e refrescava a visita.

const PRECO_AGUA := 9171
const GORJETA_AGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AGUA)
	comprada = true

static func gorjeta_agua() -> int:
	return GORJETA_AGUA if comprada else 0
