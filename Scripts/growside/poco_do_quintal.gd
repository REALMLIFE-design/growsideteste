class_name PoçoDoQuintal
extends RefCounted

## Fatia 1626: o poço do quintal dava a água gelada da rolda da tarde e a visita que puxava a corda do poço tomava o copo da água mais doce da rua e cada visita rendia prata

const PRECO_poco := 3727
const GORJETA_poco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_poco)
	comprada = true

static func gorjeta_poco() -> int:
	return GORJETA_poco if comprada else 0
