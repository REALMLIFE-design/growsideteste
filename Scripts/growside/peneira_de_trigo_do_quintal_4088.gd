class_name PeneiraDeTrigoDoQuintalLote4088
extends RefCounted

## Fatia 4088: Peneira de Trigo do Quintal, O peneira de trigo do quintal foi adicionado ao jogo..

const PRECO_PENEIRA_DE_TRIGO_DO_QUINTAL := 9751
const GORJETA_PENEIRA_DE_TRIGO_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRA_DE_TRIGO_DO_QUINTAL)
	comprada = true

static func gorjeta_peneira_de_trigo_do_quintal() -> int:
	return GORJETA_PENEIRA_DE_TRIGO_DO_QUINTAL if comprada else 0
