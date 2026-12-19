class_name PanelaDeFeijaoCaupiDoQuintal
extends RefCounted

## Fatia 3798: Panela de Feijao Caupi do Quintal, A panela de feijao caupi do quintal cozinhava o prato da visita..

const PRECO_FEIJAO := 9461
const GORJETA_FEIJAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FEIJAO)
	comprada = true

static func gorjeta_feijao() -> int:
	return GORJETA_FEIJAO if comprada else 0
