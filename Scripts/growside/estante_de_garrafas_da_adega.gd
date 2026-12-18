class_name EstanteDeGarrafasDaAdega
extends RefCounted

## Fatia 1246: a estante de garrafas na parede da adega mostrava o estoque todo arrumado e a visita confiava na prateleira e pedia sem medo e cada visita rendia prata

const PRECO_ESTANTE := 2599
const GORJETA_ESTANTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTANTE)
	comprada = true

static func gorjeta_estante() -> int:
	return GORJETA_ESTANTE if comprada else 0
