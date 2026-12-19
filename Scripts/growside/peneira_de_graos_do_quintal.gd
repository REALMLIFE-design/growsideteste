class_name PeneiraDeGraosDoQuintal
extends RefCounted

## Fatia 3998: Peneira de Graos do Quintal, A peneira de graos do quintal preparava o solo das mudas..

const PRECO_GRAOS_PENEIRA := 9661
const GORJETA_GRAOS_PENEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GRAOS_PENEIRA)
	comprada = true

static func gorjeta_graos_peneira() -> int:
	return GORJETA_GRAOS_PENEIRA if comprada else 0
