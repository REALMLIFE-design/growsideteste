class_name PeneiraDeFeijaoDoQuintal
extends RefCounted

## Fatia 4028: Peneira de Feijao do Quintal, A peneira de feijao do quintal preparava o solo das mudas..

const PRECO_FEIJAO_PENEIRA := 9691
const GORJETA_FEIJAO_PENEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FEIJAO_PENEIRA)
	comprada = true

static func gorjeta_feijao_peneira() -> int:
	return GORJETA_FEIJAO_PENEIRA if comprada else 0
