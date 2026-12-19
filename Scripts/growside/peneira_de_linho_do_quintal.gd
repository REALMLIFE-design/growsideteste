class_name PeneiraDeLinhoDoQuintal
extends RefCounted

## Fatia 4058: Peneira de Linho do Quintal, A peneira de linho do quintal preparava o solo das mudas..

const PRECO_LINHO_PENEIRA := 9721
const GORJETA_LINHO_PENEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LINHO_PENEIRA)
	comprada = true

static func gorjeta_linho_peneira() -> int:
	return GORJETA_LINHO_PENEIRA if comprada else 0
