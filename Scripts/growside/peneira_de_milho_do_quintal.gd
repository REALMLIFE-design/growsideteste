class_name PeneiraDeMilhoDoQuintal
extends RefCounted

## Fatia 4008: Peneira de Milho do Quintal, A peneira de milho do quintal preparava o solo das mudas..

const PRECO_MILHO_PENEIRA := 9671
const GORJETA_MILHO_PENEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MILHO_PENEIRA)
	comprada = true

static func gorjeta_milho_peneira() -> int:
	return GORJETA_MILHO_PENEIRA if comprada else 0
