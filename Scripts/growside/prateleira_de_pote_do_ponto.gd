class_name PrateleiraDePoteDoPonto
extends RefCounted

## Fatia 1452: a prateleira de pote de vidro na parede do ponto mostrava o doce da semana e a visita que apontava o pote levava o doce enrolado em papel manteiga e cada visita rendia prata

const PRECO_pratelepote := 3205
const GORJETA_pratelepote := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pratelepote)
	comprada = true

static func gorjeta_pratelepote() -> int:
	return GORJETA_pratelepote if comprada else 0
