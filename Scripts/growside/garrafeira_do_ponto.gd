class_name GarrafeiraDoPonto
extends RefCounted

## Fatia 1492: a garrafeira atrás do balcão do ponto guardava o litro do freguês de sempre e a visita que enchia o litro na garrafeira pagava o refresco do mês e cada visita rendia prata

const PRECO_garrafeira := 3325
const GORJETA_garrafeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_garrafeira)
	comprada = true

static func gorjeta_garrafeira() -> int:
	return GORJETA_garrafeira if comprada else 0
