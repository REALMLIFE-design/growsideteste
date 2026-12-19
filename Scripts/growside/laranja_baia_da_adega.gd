class_name LaranjaBaiaDaAdega
extends RefCounted

## Fatia 1900: a laranja baía da adega empilhava no caixote do canto da porta e o fregues que espremia a laranja baía da adega levava o suco da manhã pro balcão e cada visita rendia prata

const PRECO_laranjabaia := 4549
const GORJETA_laranjabaia := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_laranjabaia)
	comprada = true

static func gorjeta_laranjabaia() -> int:
	return GORJETA_laranjabaia if comprada else 0
