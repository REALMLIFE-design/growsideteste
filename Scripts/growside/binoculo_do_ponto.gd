class_name BinoculoDoPonto
extends RefCounted

## Fatia 3619: Binoculo do Ponto, O binoculo do ponto de venda observava o movimento da estrada..

const PRECO_OLHAR := 9282
const GORJETA_OLHAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_OLHAR)
	comprada = true

static func gorjeta_olhar() -> int:
	return GORJETA_OLHAR if comprada else 0
