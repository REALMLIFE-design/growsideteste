class_name LampadaDeTetoDoPonto
extends RefCounted

## Fatia 3819: Lampada de Teto do Ponto, A lampada de teto do ponto de venda iluminava toda a plataforma..

const PRECO_LUZ := 9482
const GORJETA_LUZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUZ)
	comprada = true

static func gorjeta_luz() -> int:
	return GORJETA_LUZ if comprada else 0
