class_name BaldeDeGeloDaAdega
extends RefCounted

## Fatia 2005: o balde de gelo da adega resfriou a garrafa da comemoração com o zunido do gelo picado e o fregues que tirou do balde de gelo da adega brindou a conquista da semana e cada visita rendia prata

const PRECO_BALDEGELO := 4864
const GORJETA_BALDEGELO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALDEGELO)
	comprada = true

static func gorjeta_baldegelo() -> int:
	return GORJETA_BALDEGELO if comprada else 0
