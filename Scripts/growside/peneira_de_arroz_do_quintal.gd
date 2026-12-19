class_name PeneiraDeArrozDoQuintal
extends RefCounted

## Fatia 4038: Peneira de Arroz do Quintal, A peneira de arroz do quintal preparava o solo das mudas..

const PRECO_ARROZ_PENEIRA := 9701
const GORJETA_ARROZ_PENEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ARROZ_PENEIRA)
	comprada = true

static func gorjeta_arroz_peneira() -> int:
	return GORJETA_ARROZ_PENEIRA if comprada else 0
