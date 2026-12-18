class_name HorarioDaLousaDoPonto
extends RefCounted

## Fatia 2812: o horario da lousa do ponto mudava com o giz do cobrador e a visita que lia o horario na lousa ajustava o relógio de corda no pulso e cada visita rendia prata

const PRECO_HORARIOLOUSA := 7285
const GORJETA_HORARIOLOUSA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_HORARIOLOUSA)
	comprada = true

static func gorjeta_horariolousa() -> int:
	return GORJETA_HORARIOLOUSA if comprada else 0
