class_name GuardaSolDaEsquina
extends RefCounted

## Fatia 3690: Guarda Sol da Esquina, O guarda sol da esquina protegia a banca dos raios do meio dia..

const PRECO_SOL := 9353
const GORJETA_SOL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SOL)
	comprada = true

static func gorjeta_sol() -> int:
	return GORJETA_SOL if comprada else 0
