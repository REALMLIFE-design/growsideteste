class_name SinaleiraDoPonto
extends RefCounted

## Fatia 3596: Sinaleira do Ponto, A sinaleira do ponto de venda organizava o fluxo de carros na rua..

const PRECO_SINALEIRA := 9259
const GORJETA_SINALEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SINALEIRA)
	comprada = true

static func gorjeta_sinaleira() -> int:
	return GORJETA_SINALEIRA if comprada else 0
