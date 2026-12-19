class_name PeneiraDeAveiaDoQuintal
extends RefCounted

## Fatia 4108: Peneira de Aveia do Quintal, O peneira de aveia do quintal foi adicionado ao jogo..

const PRECO_PENEIRA_DE_AVEIA_DO_QUINTAL := 9771
const GORJETA_PENEIRA_DE_AVEIA_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRA_DE_AVEIA_DO_QUINTAL)
	comprada = true

static func gorjeta_peneira_de_aveia_do_quintal() -> int:
	return GORJETA_PENEIRA_DE_AVEIA_DO_QUINTAL if comprada else 0
