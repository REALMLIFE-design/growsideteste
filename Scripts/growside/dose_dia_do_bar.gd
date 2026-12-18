class_name DoseDiaDoBar
extends RefCounted

## Fatia 1718: a dose do dia do bar saía em promoção no lousa do balcão e o fregues que caçava a dose do dia do bar chegava antes do meio-dia e cada visita rendia prata

const PRECO_dosedia := 4003
const GORJETA_dosedia := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_dosedia)
	comprada = true

static func gorjeta_dosedia() -> int:
	return GORJETA_dosedia if comprada else 0
