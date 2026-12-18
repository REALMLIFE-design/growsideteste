class_name BicoDaAdega
extends RefCounted

## Fatia 1745: o bico da adega dosava a pinga do teste do balcão e o fregues que provava do bico da adega aprovava a safra na hora e cada visita rendia prata

const PRECO_bico := 4084
const GORJETA_bico := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bico)
	comprada = true

static func gorjeta_bico() -> int:
	return GORJETA_bico if comprada else 0
