class_name PanelaDeFeijaoBrancoDoQuintal
extends RefCounted

## Fatia 3768: Panela de Feijao Branco do Quintal, A panela de feijao branco do quintal cozinhava o prato da visita..

const PRECO_FEIJAO := 9431
const GORJETA_FEIJAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FEIJAO)
	comprada = true

static func gorjeta_feijao() -> int:
	return GORJETA_FEIJAO if comprada else 0
