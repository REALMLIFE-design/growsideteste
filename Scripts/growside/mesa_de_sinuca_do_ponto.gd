class_name MesaDeSinucaDoPonto
extends RefCounted

## Fatia 2442: A mesa de sinuca do fundos do ponto, com pano verde remendado, onde se decide de tudo menos aposta em dinheiro.

const PRECO_mesasinuca := 6175
const GORJETA_mesasinuca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_mesasinuca)
	comprada = true

static func gorjeta_mesasinuca() -> int:
	return GORJETA_mesasinuca if comprada else 0
