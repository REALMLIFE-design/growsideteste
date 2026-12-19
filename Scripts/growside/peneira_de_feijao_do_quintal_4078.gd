class_name PeneiraDeFeijaoDoQuintalLote4078
extends RefCounted

## Fatia 4078: Peneira de Feijao do Quintal, O peneira de feijao do quintal foi adicionado ao jogo..

const PRECO_PENEIRA_DE_FEIJAO_DO_QUINTAL := 9741
const GORJETA_PENEIRA_DE_FEIJAO_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRA_DE_FEIJAO_DO_QUINTAL)
	comprada = true

static func gorjeta_peneira_de_feijao_do_quintal() -> int:
	return GORJETA_PENEIRA_DE_FEIJAO_DO_QUINTAL if comprada else 0
