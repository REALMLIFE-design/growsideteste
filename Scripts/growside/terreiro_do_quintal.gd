class_name TerreiroDoQuintal
extends RefCounted

## Fatia 1471: o terreiro batido no quintal secava o arroz da roça e a visita que andava no terreiro pisava o chão liso e lembrava da colheita do avô e cada visita rendia prata

const PRECO_terreiro := 3262
const GORJETA_terreiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_terreiro)
	comprada = true

static func gorjeta_terreiro() -> int:
	return GORJETA_terreiro if comprada else 0
