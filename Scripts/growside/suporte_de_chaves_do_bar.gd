class_name SuporteDeChavesDoBar
extends RefCounted

## Fatia 1593: o suporte de chaves do bar guardava a chave do depósito da cerveja e a visita que pedia a chave do freezer virava o sócio do estoque e cada visita rendia prata

const PRECO_chaves := 3628
const GORJETA_chaves := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chaves)
	comprada = true

static func gorjeta_chaves() -> int:
	return GORJETA_chaves if comprada else 0
