class_name ControleDeEmbarqueDoPonto
extends RefCounted

## Fatia 3786: Controle de Embarque do Ponto, O controle de embarque do ponto de venda organizava a saida dos passageiros..

const PRECO_EMBARQUE := 9449
const GORJETA_EMBARQUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_EMBARQUE)
	comprada = true

static func gorjeta_embarque() -> int:
	return GORJETA_EMBARQUE if comprada else 0
