class_name CasinhaDeCachorroDoQuintal
extends RefCounted

## Fatia 1566: a casinha de cachorro do quintal abrigava o cão da porteira e a visita que fazia carinho no cão entrava no quintal sem medo e cada visita rendia prata

const PRECO_cachorro := 3547
const GORJETA_cachorro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cachorro)
	comprada = true

static func gorjeta_cachorro() -> int:
	return GORJETA_cachorro if comprada else 0
