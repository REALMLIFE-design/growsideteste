class_name PrateleiraDeGarrafaDaAdega
extends RefCounted

## Fatia 2175: a prateleira de garrafa da adega enfileirava o vinho da casa na estante de sempre e cada visita rendia prata

const PRECO_PRATGARRAFA := 5374
const GORJETA_PRATGARRAFA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATGARRAFA)
	comprada = true

static func gorjeta_pratgarrafa() -> int:
	return GORJETA_PRATGARRAFA if comprada else 0
