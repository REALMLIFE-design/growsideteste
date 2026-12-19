class_name SpotDoPonto
extends RefCounted

## Fatia 3719: Spot do Ponto, O spot do ponto de venda destacava a placa da empresa na noite..

const PRECO_LUZ := 9382
const GORJETA_LUZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUZ)
	comprada = true

static func gorjeta_luz() -> int:
	return GORJETA_LUZ if comprada else 0
