class_name PeneiraDeFibrasDoQuintal
extends RefCounted

## Fatia 3978: Peneira de Fibras do Quintal, A peneira de fibras do quintal preparava o solo das mudas..

const PRECO_FIBRAS := 9641
const GORJETA_FIBRAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FIBRAS)
	comprada = true

static func gorjeta_fibras() -> int:
	return GORJETA_FIBRAS if comprada else 0
