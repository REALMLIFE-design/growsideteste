class_name GarrafaDaAguaDoPonto
extends RefCounted

## Fatia 2997: a garrafa da agua do ponto de plástico grosso rodava na fila no calor das quatro e a visita que bebeu da garrafa da agua devolveu cheia no dia seguinte e cada visita rendia prata

const PRECO_GARRAFAGUA := 7840
const GORJETA_GARRAFAGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFAGUA)
	comprada = true

static func gorjeta_garrafagua() -> int:
	return GORJETA_GARRAFAGUA if comprada else 0
