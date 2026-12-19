class_name PaineiraDoQuintal
extends RefCounted

## Fatia 1801: a paineira do quintal soltava as flores rosadas no muro do fundo e a visita que olhava a paineira do quintal levava a flor pro vidro do carro e cada visita rendia prata

const PRECO_paineira := 4252
const GORJETA_paineira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_paineira)
	comprada = true

static func gorjeta_paineira() -> int:
	return GORJETA_paineira if comprada else 0
