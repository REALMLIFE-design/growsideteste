class_name LampadaDeChaoDoPonto
extends RefCounted

## Fatia 3839: Lampada de Chao do Ponto, A lampada de chao do ponto de venda iluminava a area de embarque..

const PRECO_LUZ := 9502
const GORJETA_LUZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUZ)
	comprada = true

static func gorjeta_luz() -> int:
	return GORJETA_LUZ if comprada else 0
