class_name ControleDeTransitoDoPonto
extends RefCounted

## Fatia 3806: Controle de Transito do Ponto, O controle de transito do ponto de venda organizava o fluxo de passageiros..

const PRECO_TRANSITO := 9469
const GORJETA_TRANSITO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRANSITO)
	comprada = true

static func gorjeta_transito() -> int:
	return GORJETA_TRANSITO if comprada else 0
