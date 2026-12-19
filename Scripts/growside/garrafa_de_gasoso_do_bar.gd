class_name GarrafaDeGasosoDoBar
extends RefCounted

## Fatia 2073: a garrafa de gasoso do bar estourou o brinde da mesa com a tampa cedida de sempre e o fregues que abriu a garrafa de gasoso do bar e cada visita rendia prata

const PRECO_GASOSO := 5068
const GORJETA_GASOSO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GASOSO)
	comprada = true

static func gorjeta_gasoso() -> int:
	return GORJETA_GASOSO if comprada else 0
