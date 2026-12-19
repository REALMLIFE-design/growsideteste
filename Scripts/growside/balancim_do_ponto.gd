class_name BalancimDoPonto
extends RefCounted

## Fatia 3679: Balancim do Ponto, O balancim do ponto de venda sinalizava a hora da saida do onibus..

const PRECO_SINAL := 9342
const GORJETA_SINAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SINAL)
	comprada = true

static func gorjeta_sinal() -> int:
	return GORJETA_SINAL if comprada else 0
