class_name PilãoDaAdega
extends RefCounted

## Fatia 1510: o pilão de madeira no canto da adega socava o alho do tempero e a visita que ouvia o soco do pilão já sabia que o almoço tava começando e cada visita rendia prata

const PRECO_pilao := 3379
const GORJETA_pilao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pilao)
	comprada = true

static func gorjeta_pilao() -> int:
	return GORJETA_pilao if comprada else 0
