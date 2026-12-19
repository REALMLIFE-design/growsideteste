class_name PanelaDeFeijaoFradinhoDoQuintal
extends RefCounted

## Fatia 3788: Panela de Feijao Fradinho do Quintal, A panela de feijao fradinho do quintal cozinhava o prato da visita..

const PRECO_FEIJAO := 9451
const GORJETA_FEIJAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FEIJAO)
	comprada = true

static func gorjeta_feijao() -> int:
	return GORJETA_FEIJAO if comprada else 0
