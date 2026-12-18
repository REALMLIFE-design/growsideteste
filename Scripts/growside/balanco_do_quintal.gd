class_name BalançoDoQuintal
extends RefCounted

## Fatia 1616: o balanço do quintal embalava a criançada da tarde no galho da mangueira e a visita que empurrava o balanço lembrava da própria infância e cada visita rendia prata

const PRECO_balanco := 3697
const GORJETA_balanco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balanco)
	comprada = true

static func gorjeta_balanco() -> int:
	return GORJETA_balanco if comprada else 0
