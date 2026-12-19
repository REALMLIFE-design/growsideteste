class_name RefletorDeGuicheDoPonto
extends RefCounted

## Fatia 3779: Refletor de Guiche do Ponto, O refletor de guiche do ponto de venda iluminava o atendimento..

const PRECO_LUZ := 9442
const GORJETA_LUZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUZ)
	comprada = true

static func gorjeta_luz() -> int:
	return GORJETA_LUZ if comprada else 0
