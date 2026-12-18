class_name CopoDeRequeijaoDoPonto
extends RefCounted

## Fatia 2217: o copo de requeijao do ponto guardou a lapiseira do balcao e cada visita rendia prata

const PRECO_COPOREQUEI := 5500
const GORJETA_COPOREQUEI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COPOREQUEI)
	comprada = true

static func gorjeta_coporequei() -> int:
	return GORJETA_COPOREQUEI if comprada else 0
