class_name ChaleDeBarroDoQuintal
extends RefCounted

## Fatia 2401: Chale de barro no fogao do quintal e cada visita rendia prata

const PRECO_chale := 6052
const GORJETA_chale := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chale)
	comprada = true

static func gorjeta_chale() -> int:
	return GORJETA_chale if comprada else 0
