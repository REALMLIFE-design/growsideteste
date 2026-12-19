class_name PeneiraDeLinhoDoQuintalLote4138
extends RefCounted

## Fatia 4138: Peneira de Linho do Quintal, O peneira de linho do quintal foi adicionado ao jogo..

const PRECO_PENEIRA_DE_LINHO_DO_QUINTAL := 9801
const GORJETA_PENEIRA_DE_LINHO_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRA_DE_LINHO_DO_QUINTAL)
	comprada = true

static func gorjeta_peneira_de_linho_do_quintal() -> int:
	return GORJETA_PENEIRA_DE_LINHO_DO_QUINTAL if comprada else 0
