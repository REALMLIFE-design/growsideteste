class_name FiltroDeChaDoBar
extends RefCounted

## Fatia 3887: Filtro de Cha do Bar, O filtro de cha do bar preparava a bebida da visita..

const PRECO_CHA_BAR := 9550
const GORJETA_CHA_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHA_BAR)
	comprada = true

static func gorjeta_cha_bar() -> int:
	return GORJETA_CHA_BAR if comprada else 0
