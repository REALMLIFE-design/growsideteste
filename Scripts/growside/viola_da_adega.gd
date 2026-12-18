class_name ViolaDaAdega
extends RefCounted

## Fatia 1295: a viola de dez cordas pendurada na parede da adega tocava moda de viola na sexta e o fregues cantava baixinho junto e pedia mais uma e cada visita rendia prata

const PRECO_VIOLA := 2734
const GORJETA_VIOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VIOLA)
	comprada = true

static func gorjeta_viola() -> int:
	return GORJETA_VIOLA if comprada else 0
