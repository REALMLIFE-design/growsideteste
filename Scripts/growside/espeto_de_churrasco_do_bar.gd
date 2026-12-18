class_name EspetoDeChurrascoDoBar
extends RefCounted

## Fatia 2828: o espeto de churrasco do bar rodava na brasa da tarde de domingo e a visita que esperava o espeto do ponto cheio ouvia o chiado da carne e cada visita rendia prata

const PRECO_ESPETO := 7333
const GORJETA_ESPETO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPETO)
	comprada = true

static func gorjeta_espeto() -> int:
	return GORJETA_ESPETO if comprada else 0
