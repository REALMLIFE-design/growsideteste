class_name PipaDeAguaDoAdego
extends RefCounted

## Fatia 2800: a pipa de agua do adego chegava do carro pipa da semana e a visita que lavava o copo na agua da pipa levava o frescor da agua da caatinga e cada visita rendia prata

const PRECO_PIPAAGUA := 7249
const GORJETA_PIPAAGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIPAAGUA)
	comprada = true

static func gorjeta_pipaagua() -> int:
	return GORJETA_PIPAAGUA if comprada else 0
