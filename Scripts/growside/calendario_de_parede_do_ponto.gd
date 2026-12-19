class_name CalendárioDeParedeDoPonto
extends RefCounted

## Fatia 1517: o calendário de parede do ponto virava o tempo da freguesia e a visita que olhava o calendário já marcava a próxima feira e cada visita rendia prata

const PRECO_calendarioponto := 3400
const GORJETA_calendarioponto := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_calendarioponto)
	comprada = true

static func gorjeta_calendarioponto() -> int:
	return GORJETA_calendarioponto if comprada else 0
