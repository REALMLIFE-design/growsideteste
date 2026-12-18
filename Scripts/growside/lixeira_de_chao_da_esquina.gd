class_name LixeiraDeChaoDaEsquina
extends RefCounted

## Fatia 2309: lixeira de chao que cuidava da rua limpa e cada visita rendia prata

const PRECO_LIXCHAO := 5776
const GORJETA_LIXCHAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIXCHAO)
	comprada = true

static func gorjeta_lixchao() -> int:
	return GORJETA_LIXCHAO if comprada else 0
