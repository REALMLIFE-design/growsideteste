class_name PeneiraDeQuinoaDoQuintal
extends RefCounted

## Fatia 4068: Peneira de Quinoa do Quintal, A peneira de quinoa do quintal preparava o solo das mudas..

const PRECO_QUINOA_PENEIRA := 9731
const GORJETA_QUINOA_PENEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUINOA_PENEIRA)
	comprada = true

static func gorjeta_quinoa_peneira() -> int:
	return GORJETA_QUINOA_PENEIRA if comprada else 0
