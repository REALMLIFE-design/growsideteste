class_name HorarioDaPortaDoPonto
extends RefCounted

## Fatia 2932: o horario da porta do ponto escrito na plaquinha de papelao mudava a gosto do cobrador e a visita que decorou o horario da porta nunca esperou em vão e cada visita rendia prata

const PRECO_HORARIOPORTA := 7645
const GORJETA_HORARIOPORTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_HORARIOPORTA)
	comprada = true

static func gorjeta_horarioporta() -> int:
	return GORJETA_HORARIOPORTA if comprada else 0
