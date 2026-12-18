class_name CestaDoAbacateDaEsquina
extends RefCounted

## Fatia 3114: a cesta do abacate da esquina de palha trançada amorteceu a fruta no caminho da carroça e a visita que carregou a cesta do abacate levou o creme verde da sobremesa e cada visita rendia prata

const PRECO_CESTAABACATE := 8191
const GORJETA_CESTAABACATE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTAABACATE)
	comprada = true

static func gorjeta_cestaabacate() -> int:
	return GORJETA_CESTAABACATE if comprada else 0
