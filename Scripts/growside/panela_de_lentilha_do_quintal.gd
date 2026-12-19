class_name PanelaDeLentilhaDoQuintal
extends RefCounted

## Fatia 3748: Panela de Lentilha do Quintal, A panela de lentilha do quintal cozinhava o ensopado da visita..

const PRECO_LENTILHA := 9411
const GORJETA_LENTILHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LENTILHA)
	comprada = true

static func gorjeta_lentilha() -> int:
	return GORJETA_LENTILHA if comprada else 0
