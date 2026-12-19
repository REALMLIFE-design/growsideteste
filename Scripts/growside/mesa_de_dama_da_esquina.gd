class_name MesaDeDamaDaEsquina
extends RefCounted

## Fatia 1614: a mesa de dama da esquina reunia o desafio da tarde na porta da barbearia e a visita que sentava na mesa da dama virava o rival da rua e cada visita rendia prata

const PRECO_dama := 3691
const GORJETA_dama := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_dama)
	comprada = true

static func gorjeta_dama() -> int:
	return GORJETA_dama if comprada else 0
