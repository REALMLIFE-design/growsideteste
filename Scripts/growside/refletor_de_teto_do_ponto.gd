class_name RefletorDeTetoDoPonto
extends RefCounted

## Fatia 3729: Refletor de Teto do Ponto, O refletor de teto do ponto de venda iluminava toda a plataforma..

const PRECO_LUZ := 9392
const GORJETA_LUZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUZ)
	comprada = true

static func gorjeta_luz() -> int:
	return GORJETA_LUZ if comprada else 0
