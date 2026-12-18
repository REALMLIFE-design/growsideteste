class_name CaixaDeCaboDaEsquina
extends RefCounted

## Fatia 2529: A caixa de cabo da esquina, de ferro no chao, que serve de degrau, de mesa de dominó e de marco do encontro.

const PRECO_caixcabo := 6436
const GORJETA_caixcabo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixcabo)
	comprada = true

static func gorjeta_caixcabo() -> int:
	return GORJETA_caixcabo if comprada else 0
