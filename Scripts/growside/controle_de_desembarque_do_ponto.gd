class_name ControleDeDesembarqueDoPonto
extends RefCounted

## Fatia 3796: Controle de Desembarque do Ponto, O controle de desembarque do ponto de venda organizava a entrada dos passageiros..

const PRECO_DESEMBARQUE := 9459
const GORJETA_DESEMBARQUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DESEMBARQUE)
	comprada = true

static func gorjeta_desembarque() -> int:
	return GORJETA_DESEMBARQUE if comprada else 0
