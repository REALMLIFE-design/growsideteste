class_name PeneiraDeSedaDoQuintalLote4158
extends RefCounted

## Fatia 4158: Peneira de Seda do Quintal, O peneira de seda do quintal foi adicionado ao jogo..

const PRECO_PENEIRA_DE_SEDA_DO_QUINTAL := 9821
const GORJETA_PENEIRA_DE_SEDA_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRA_DE_SEDA_DO_QUINTAL)
	comprada = true

static func gorjeta_peneira_de_seda_do_quintal() -> int:
	return GORJETA_PENEIRA_DE_SEDA_DO_QUINTAL if comprada else 0
