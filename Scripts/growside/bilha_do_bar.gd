class_name BilhaDoBar
extends RefCounted

## Fatia 2388: Bilha de vinho na prateleira do bar e cada visita rendia prata

const PRECO_bilha := 6013
const GORJETA_bilha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bilha)
	comprada = true

static func gorjeta_bilha() -> int:
	return GORJETA_bilha if comprada else 0
