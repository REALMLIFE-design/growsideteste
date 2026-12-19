class_name RefletorDeBancadaDoPonto
extends RefCounted

## Fatia 3759: Refletor de Bancada do Ponto, O refletor de bancada do ponto de venda iluminava o atendimento..

const PRECO_LUZ := 9422
const GORJETA_LUZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUZ)
	comprada = true

static func gorjeta_luz() -> int:
	return GORJETA_LUZ if comprada else 0
