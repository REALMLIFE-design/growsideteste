class_name CalendarioDaParedeDoPonto
extends RefCounted

## Fatia 2002: o calendario da parede do ponto marcava a data das contas com o risco da caneta esferográfica e a visita que olhou o calendario da parede do ponto lembrou o vencimento do mês e cada visita rendia prata

const PRECO_CALENDARIOPAREDE := 4855
const GORJETA_CALENDARIOPAREDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CALENDARIOPAREDE)
	comprada = true

static func gorjeta_calendarioparede() -> int:
	return GORJETA_CALENDARIOPAREDE if comprada else 0
