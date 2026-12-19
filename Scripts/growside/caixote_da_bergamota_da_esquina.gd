class_name CaixoteDaBergamotaDaEsquina
extends RefCounted

## Fatia 3109: o caixote da bergamota da esquina perfumou a banca inteira do inverno da rua e a visita que descascou a bergamota do caixote dividiu os gomos com a fila e cada visita rendia prata

const PRECO_CAIXOTEBERGAMOTA := 8176
const GORJETA_CAIXOTEBERGAMOTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXOTEBERGAMOTA)
	comprada = true

static func gorjeta_caixotebergamota() -> int:
	return GORJETA_CAIXOTEBERGAMOTA if comprada else 0
