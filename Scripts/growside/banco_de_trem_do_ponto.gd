class_name BancoDeTremDoPonto
extends RefCounted

## Fatia 3591: Banco de Trem do Ponto, O banco de trem do ponto de venda balanceava com a espera do onibus..

const PRECO_TREM := 9254
const GORJETA_TREM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TREM)
	comprada = true

static func gorjeta_trem() -> int:
	return GORJETA_TREM if comprada else 0
