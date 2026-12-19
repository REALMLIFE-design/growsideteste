class_name LampadaDeParedeDoPonto
extends RefCounted

## Fatia 3829: Lampada de Parede do Ponto, A lampada de parede do ponto de venda iluminava a area de espera..

const PRECO_LUZ := 9492
const GORJETA_LUZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUZ)
	comprada = true

static func gorjeta_luz() -> int:
	return GORJETA_LUZ if comprada else 0
