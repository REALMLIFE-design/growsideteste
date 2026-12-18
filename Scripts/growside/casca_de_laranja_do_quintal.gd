class_name CascaDeLaranjaDoQuintal
extends RefCounted

## Fatia 1881: a casca de laranja do quintal secava no parapeito da janela pro chá da tarde e a visita que cheirava a casca de laranja do quintal pedia a receita da vó e cada visita rendia prata

const PRECO_cascalaranja := 4492
const GORJETA_cascalaranja := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cascalaranja)
	comprada = true

static func gorjeta_cascalaranja() -> int:
	return GORJETA_cascalaranja if comprada else 0
