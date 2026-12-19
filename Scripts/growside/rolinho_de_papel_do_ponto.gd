class_name RolinhoDePapelDoPonto
extends RefCounted

## Fatia 2137: o rolinho de papel do ponto anotava o freguês do dia na bobina de sempre e cada visita rendia prata

const PRECO_ROLPAPEL := 5260
const GORJETA_ROLPAPEL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLPAPEL)
	comprada = true

static func gorjeta_rolipapel() -> int:
	return GORJETA_ROLPAPEL if comprada else 0
