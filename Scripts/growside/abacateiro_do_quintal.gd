class_name AbacateiroDoQuintal
extends RefCounted

## Fatia 1726: o abacateiro do quintal dava a fruta do creme no tempo da colheita e a visita que ganhava do abacateiro do quintal voltava com a vasilha emprestada e cada visita rendia prata

const PRECO_abacateiro := 4027
const GORJETA_abacateiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_abacateiro)
	comprada = true

static func gorjeta_abacateiro() -> int:
	return GORJETA_abacateiro if comprada else 0
