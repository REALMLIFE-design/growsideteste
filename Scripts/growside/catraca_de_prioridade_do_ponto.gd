class_name CatracaDePrioridadeDoPonto
extends RefCounted

## Fatia 3989: Catraca de Prioridade do Ponto, A catraca de prioridade do ponto organizava a fila da linha..

const PRECO_CATRACA_PRIORIDADE := 9652
const GORJETA_CATRACA_PRIORIDADE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_PRIORIDADE)
	comprada = true

static func gorjeta_catraca_prioridade() -> int:
	return GORJETA_CATRACA_PRIORIDADE if comprada else 0
