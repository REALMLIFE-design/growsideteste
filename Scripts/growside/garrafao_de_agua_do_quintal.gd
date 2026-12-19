class_name GarrafaoDeAguaDoQuintal
extends RefCounted

## Fatia 2526: O garrafao de agua do quintal, cheio no poço da vizinha, que mata a sede do roçado e do visitante sem pedir nada.

const PRECO_garragua := 6427
const GORJETA_garragua := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_garragua)
	comprada = true

static func gorjeta_garragua() -> int:
	return GORJETA_garragua if comprada else 0
