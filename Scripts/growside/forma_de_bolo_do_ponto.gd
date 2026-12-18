class_name FormaDeBoloDoPonto
extends RefCounted

## Fatia 1357: a forma de bolo furada na prateleira do ponto era a mãe de todo bolo da casa e a visita que provava o pedaço da forma já pedia a receita antes de engolir e cada visita rendia prata

const PRECO_FORMA := 2920
const GORJETA_FORMA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORMA)
	comprada = true

static func gorjeta_forma() -> int:
	return GORJETA_FORMA if comprada else 0
