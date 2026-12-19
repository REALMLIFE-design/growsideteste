class_name RefletorDeBalcaoDoPonto
extends RefCounted

## Fatia 3769: Refletor de Balcao do Ponto, O refletor de balcao do ponto de venda iluminava o atendimento..

const PRECO_LUZ := 9432
const GORJETA_LUZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUZ)
	comprada = true

static func gorjeta_luz() -> int:
	return GORJETA_LUZ if comprada else 0
