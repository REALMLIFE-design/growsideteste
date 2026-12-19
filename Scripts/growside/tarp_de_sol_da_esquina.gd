class_name TarpDeSolDaEsquina
extends RefCounted

## Fatia 3780: Tarp de Sol da Esquina, O tarp de sol da esquina protegia a banca dos raios fortes do meio dia..

const PRECO_SOL := 9443
const GORJETA_SOL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SOL)
	comprada = true

static func gorjeta_sol() -> int:
	return GORJETA_SOL if comprada else 0
