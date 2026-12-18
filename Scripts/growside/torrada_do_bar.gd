class_name TorradaDoBar
extends RefCounted

## Fatia 1903: a torrada do bar estalava na chapa do café da manhã e o fregues que mordia a torrada do bar pedia a manteiga derretida por cima sem pedintes e cada visita rendia prata

const PRECO_torrada := 4558
const GORJETA_torrada := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_torrada)
	comprada = true

static func gorjeta_torrada() -> int:
	return GORJETA_torrada if comprada else 0
