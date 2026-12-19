class_name RefletorDeParedeDoPonto
extends RefCounted

## Fatia 3739: Refletor de Parede do Ponto, O refletor de parede do ponto de venda iluminava a area de espera..

const PRECO_LUZ := 9402
const GORJETA_LUZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUZ)
	comprada = true

static func gorjeta_luz() -> int:
	return GORJETA_LUZ if comprada else 0
