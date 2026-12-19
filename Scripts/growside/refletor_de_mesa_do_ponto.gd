class_name RefletorDeMesaDoPonto
extends RefCounted

## Fatia 3789: Refletor de Mesa do Ponto, O refletor de mesa do ponto de venda iluminava a area de atendimento..

const PRECO_LUZ := 9452
const GORJETA_LUZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUZ)
	comprada = true

static func gorjeta_luz() -> int:
	return GORJETA_LUZ if comprada else 0
