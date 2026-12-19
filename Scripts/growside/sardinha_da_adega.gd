class_name SardinhaDaAdega
extends RefCounted

## Fatia 1785: a sardinha da adega vinha na tábua com a dose da casa e o fregues que petiscava a sardinha da adega pedia mais pão pra molhar e cada visita rendia prata

const PRECO_sardinha := 4204
const GORJETA_sardinha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sardinha)
	comprada = true

static func gorjeta_sardinha() -> int:
	return GORJETA_sardinha if comprada else 0
