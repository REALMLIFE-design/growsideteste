class_name PorcaoDoBar
extends RefCounted

## Fatia 1803: a porção do bar chegava grande na travessa do centro e o fregues que dividia a porção do bar pedia a outra pra mesa dividir de novo e cada visita rendia prata

const PRECO_porcao := 4258
const GORJETA_porcao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_porcao)
	comprada = true

static func gorjeta_porcao() -> int:
	return GORJETA_porcao if comprada else 0
