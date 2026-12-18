class_name CarrinhoDePipocaDaEsquina
extends RefCounted

## Fatia 1594: o carrinho de pipoca da esquina estourava a pipoca do cinema da praça e a visita que comprava o saco do carrinho guardava o lugar da sessão e cada visita rendia prata

const PRECO_pipocaesquina := 3631
const GORJETA_pipocaesquina := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pipocaesquina)
	comprada = true

static func gorjeta_pipocaesquina() -> int:
	return GORJETA_pipocaesquina if comprada else 0
