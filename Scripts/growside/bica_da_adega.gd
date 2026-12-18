class_name BicaDaAdega
extends RefCounted

## Fatia 1680: a bica da adega vertia a dose do barril sem pingar no balcão e o fregues que via a bica da adega correr confiava na dose cheia e cada visita rendia prata

const PRECO_bica := 3889
const GORJETA_bica := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bica)
	comprada = true

static func gorjeta_bica() -> int:
	return GORJETA_bica if comprada else 0
