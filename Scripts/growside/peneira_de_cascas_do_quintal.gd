class_name PeneiraDeCascasDoQuintal
extends RefCounted

## Fatia 3958: Peneira de Cascas do Quintal, A peneira de cascas do quintal preparava o solo das mudas..

const PRECO_CASCAS := 9621
const GORJETA_CASCAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CASCAS)
	comprada = true

static func gorjeta_cascas() -> int:
	return GORJETA_CASCAS if comprada else 0
