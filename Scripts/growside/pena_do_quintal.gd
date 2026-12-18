class_name PenaDoQuintal
extends RefCounted

## Fatia 1661: a pena do quintal voava do galinheiro pro tapete da varanda e a visita que achava a pena do quintal guardava o amuleto da sorte da casa e cada visita rendia prata

const PRECO_pena := 3832
const GORJETA_pena := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pena)
	comprada = true

static func gorjeta_pena() -> int:
	return GORJETA_pena if comprada else 0
