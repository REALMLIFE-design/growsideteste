class_name MangaDoQuintal
extends RefCounted

## Fatia 1696: a manga do quintal caía do pé alto no toldo de lona da varanda e a visita que apanhava a manga do quintal levava a sobremesa da tarde e cada visita rendia prata

const PRECO_manga := 3937
const GORJETA_manga := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_manga)
	comprada = true

static func gorjeta_manga() -> int:
	return GORJETA_manga if comprada else 0
