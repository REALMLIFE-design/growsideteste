class_name PrateleiraDoPonto
extends RefCounted

## Fatia 1267: a prateleira de madeira na parede do ponto expunha as latinhas de requeijao e o mel da vila e a visita comprava um pote por impulso e cada visita rendia prata

const PRECO_PRATELEIRA := 2650
const GORJETA_PRATELEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATELEIRA)
	comprada = true

static func gorjeta_prateleira() -> int:
	return GORJETA_PRATELEIRA if comprada else 0
