class_name HolofoteDoPonto
extends RefCounted

## Fatia 3699: Holofote do Ponto, O holofote do ponto de venda iluminava a plataforma durante a noite..

const PRECO_LUZ := 9362
const GORJETA_LUZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUZ)
	comprada = true

static func gorjeta_luz() -> int:
	return GORJETA_LUZ if comprada else 0
