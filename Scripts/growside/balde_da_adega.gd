class_name BaldeDaAdega
extends RefCounted

## Fatia 1260: o balde de gelo no balcão da adega segurava as garrafas do fregues da tarde e a visita via a sua gelada esperando e ficava pra conversar e cada visita rendia prata e cada visita rendia prata

const PRECO_BALDE := 2629
const GORJETA_BALDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALDE)
	comprada = true

static func gorjeta_balde() -> int:
	return GORJETA_BALDE if comprada else 0
