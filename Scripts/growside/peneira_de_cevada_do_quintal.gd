class_name PeneiraDeCevadaDoQuintal
extends RefCounted

## Fatia 4048: Peneira de Cevada do Quintal, A peneira de cevada do quintal preparava o solo das mudas..

const PRECO_CEVADA_PENEIRA := 9711
const GORJETA_CEVADA_PENEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CEVADA_PENEIRA)
	comprada = true

static func gorjeta_cevada_peneira() -> int:
	return GORJETA_CEVADA_PENEIRA if comprada else 0
