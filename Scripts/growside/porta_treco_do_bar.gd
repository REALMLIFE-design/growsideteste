class_name PortaTrecoDoBar
extends RefCounted

## Fatia 1958: o porta treco do bar juntava os palitos e as fichas do balcao no canto de sempre e o fregues que garfava do porta treco do bar achava um petisco perdido que ainda prestava e cada visita rendia prata

const PRECO_PORTATRECO := 4723
const GORJETA_PORTATRECO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTATRECO)
	comprada = true

static func gorjeta_portatreco() -> int:
	return GORJETA_PORTATRECO if comprada else 0
