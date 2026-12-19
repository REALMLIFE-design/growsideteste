class_name CaixaDeCebolaDaAdega
extends RefCounted

## Fatia 2135: a caixa de cebola da adega guardava o molho do pão de queijo na prateleira de sempre e cada visita rendia prata

const PRECO_CAIXACEBOLA := 5254
const GORJETA_CAIXACEBOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXACEBOLA)
	comprada = true

static func gorjeta_caixacebola() -> int:
	return GORJETA_CAIXACEBOLA if comprada else 0
