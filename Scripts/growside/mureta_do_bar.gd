class_name MuretaDoBar
extends RefCounted

## Fatia 2223: a mureta do bar sustentou o copo na calçada e cada visita rendia prata

const PRECO_MURETABAR := 5518
const GORJETA_MURETABAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURETABAR)
	comprada = true

static func gorjeta_muretabar() -> int:
	return GORJETA_MURETABAR if comprada else 0
