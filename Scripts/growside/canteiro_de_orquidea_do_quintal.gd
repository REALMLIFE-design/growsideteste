class_name CanteiroDeOrquídeaDoQuintal
extends RefCounted

## Fatia 1516: o canteiro de orquídea no sombra do quintal florescia de ano em ano e a visita que via a orquídea abrindo marcava pra voltar na floração e cada visita rendia prata

const PRECO_canteiroorqui := 3397
const GORJETA_canteiroorqui := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canteiroorqui)
	comprada = true

static func gorjeta_canteiroorqui() -> int:
	return GORJETA_canteiroorqui if comprada else 0
