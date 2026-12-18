class_name LixeiraSeletivaDaEsquina
extends RefCounted

## Fatia 2209: a lixeira seletiva da esquina organizou o canto do poste e cada visita rendia prata

const PRECO_LIXSELETIVA := 5476
const GORJETA_LIXSELETIVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIXSELETIVA)
	comprada = true

static func gorjeta_lixseletiva() -> int:
	return GORJETA_LIXSELETIVA if comprada else 0
