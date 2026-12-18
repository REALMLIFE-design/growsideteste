class_name TorresmoDoBar
extends RefCounted

## Fatia 1873: o torresmo do bar estalava no saquinho de papel da bancada e o fregues que pedia o torresmo do bar nunca deixava o último pedaço na mesa e cada visita rendia prata

const PRECO_torresmo := 4468
const GORJETA_torresmo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_torresmo)
	comprada = true

static func gorjeta_torresmo() -> int:
	return GORJETA_torresmo if comprada else 0
