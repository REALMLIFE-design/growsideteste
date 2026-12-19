class_name PanelaDeGraoDeBicoDoQuintal
extends RefCounted

## Fatia 3758: Panela de Grao de Bico do Quintal, A panela de grao de bico do quintal cozinhava o ensopado da visita..

const PRECO_GRAO := 9421
const GORJETA_GRAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GRAO)
	comprada = true

static func gorjeta_grao() -> int:
	return GORJETA_GRAO if comprada else 0
