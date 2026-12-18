class_name BaldeDaAguaDoAdego
extends RefCounted

## Fatia 2945: o balde da agua do adego de zinco batido ficava à porta pra lavar a garganta do po e a visita que bebeu do balde da agua voltou em pé na fila do dia seguinte e cada visita rendia prata

const PRECO_BALDEAGUA := 7684
const GORJETA_BALDEAGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALDEAGUA)
	comprada = true

static func gorjeta_baldeagua() -> int:
	return GORJETA_BALDEAGUA if comprada else 0
