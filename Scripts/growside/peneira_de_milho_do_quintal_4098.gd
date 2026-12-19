class_name PeneiraDeMilhoDoQuintalLote4098
extends RefCounted

## Fatia 4098: Peneira de Milho do Quintal, O peneira de milho do quintal foi adicionado ao jogo..

const PRECO_PENEIRA_DE_MILHO_DO_QUINTAL := 9761
const GORJETA_PENEIRA_DE_MILHO_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRA_DE_MILHO_DO_QUINTAL)
	comprada = true

static func gorjeta_peneira_de_milho_do_quintal() -> int:
	return GORJETA_PENEIRA_DE_MILHO_DO_QUINTAL if comprada else 0
