class_name LivroDeContasDoPonto
extends RefCounted

## Fatia 1292: o livro de contas de capa dura no balcão do ponto anotava o fiado da vila com nome e data e a visita que pagava o fiado saia de cabeça erguida e cada visita rendia prata

const PRECO_LIVRO := 2725
const GORJETA_LIVRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIVRO)
	comprada = true

static func gorjeta_livro() -> int:
	return GORJETA_LIVRO if comprada else 0
