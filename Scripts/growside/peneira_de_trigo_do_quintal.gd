class_name PeneiraDeTrigoDoQuintal
extends RefCounted

## Fatia 4018: Peneira de Trigo do Quintal, A peneira de trigo do quintal preparava o solo das mudas..

const PRECO_TRIGO_PENEIRA := 9681
const GORJETA_TRIGO_PENEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRIGO_PENEIRA)
	comprada = true

static func gorjeta_trigo_peneira() -> int:
	return GORJETA_TRIGO_PENEIRA if comprada else 0
