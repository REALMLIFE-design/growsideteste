class_name PanelaDeFeijaoDoQuintal
extends RefCounted

## Fatia 3708: Panela de Feijao do Quintal, A panela de feijao do quintal cozinhava o feijao da visita no almoco..

const PRECO_FEIJAO := 9371
const GORJETA_FEIJAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FEIJAO)
	comprada = true

static func gorjeta_feijao() -> int:
	return GORJETA_FEIJAO if comprada else 0
