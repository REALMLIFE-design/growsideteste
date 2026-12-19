class_name RefletorDeFarolDoPonto
extends RefCounted

## Fatia 3799: Refletor de Farol do Ponto, O refletor de farol do ponto de venda iluminava a saida da plataforma..

const PRECO_LUZ := 9462
const GORJETA_LUZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUZ)
	comprada = true

static func gorjeta_luz() -> int:
	return GORJETA_LUZ if comprada else 0
