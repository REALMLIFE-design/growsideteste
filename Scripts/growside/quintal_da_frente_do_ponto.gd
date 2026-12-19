class_name QuintalDaFrenteDoPonto
extends RefCounted

## Fatia 1892: o quintal da frente do ponto guardava a bicicleta do entregador sob o toldo da entrada e a visita que passava pelo quintal da frente do ponto já ouvia o rádio da loja e cada visita rendia prata

const PRECO_quintalfrente := 4525
const GORJETA_quintalfrente := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_quintalfrente)
	comprada = true

static func gorjeta_quintalfrente() -> int:
	return GORJETA_quintalfrente if comprada else 0
