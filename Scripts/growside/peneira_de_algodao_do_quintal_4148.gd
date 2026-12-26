class_name PeneiraDeAlgodaoDoQuintalLote4148
extends RefCounted

## Fatia 4148: Peneira de Algodao do Quintal, O peneira de algodao do quintal foi adicionado ao jogo..

const PRECO_PENEIRA_DE_ALGODAO_DO_QUINTAL := 9811
const GORJETA_PENEIRA_DE_ALGODAO_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRA_DE_ALGODAO_DO_QUINTAL)
	comprada = true

static func gorjeta_peneira_de_algodao_do_quintal() -> int:
	return GORJETA_PENEIRA_DE_ALGODAO_DO_QUINTAL if comprada else 0
