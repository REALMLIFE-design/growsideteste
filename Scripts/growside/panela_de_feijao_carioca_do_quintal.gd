class_name PanelaDeFeijaoCariocaDoQuintal
extends RefCounted

## Fatia 3778: Panela de Feijao Carioca do Quintal, A panela de feijao carioca do quintal cozinhava o prato da visita..

const PRECO_FEIJAO := 9441
const GORJETA_FEIJAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FEIJAO)
	comprada = true

static func gorjeta_feijao() -> int:
	return GORJETA_FEIJAO if comprada else 0
