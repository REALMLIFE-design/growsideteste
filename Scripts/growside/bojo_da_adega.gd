class_name BojoDaAdega
extends RefCounted

## Fatia 1670: o bojo da adega guardava o vinho da reserva no escuro da prateleira de baixo e o fregues que provava do bojo da adega pedia pra repetir a dose e cada visita rendia prata

const PRECO_bojo := 3859
const GORJETA_bojo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bojo)
	comprada = true

static func gorjeta_bojo() -> int:
	return GORJETA_bojo if comprada else 0
