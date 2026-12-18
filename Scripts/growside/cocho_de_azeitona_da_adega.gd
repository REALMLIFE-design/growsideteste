class_name CochoDeAzeitonaDaAdega
extends RefCounted

## Fatia 2130: o cocho de azeitona servia a porção da adega no banquinho de sempre e cada visita rendia prata

const PRECO_COCHAZEIT := 5239
const GORJETA_COCHAZEIT := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COCHAZEIT)
	comprada = true

static func gorjeta_cochazeit() -> int:
	return GORJETA_COCHAZEIT if comprada else 0
