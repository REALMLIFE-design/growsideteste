class_name MesinhaDeDominóDoBar
extends RefCounted

## Fatia 1368: a mesinha de dominó na varanda do bar era o arrasto da tarde e a visita que batia o dominó na mesa chamava atenção da rua inteira pra partida e cada visita rendia prata

const PRECO_DOMINO := 2953
const GORJETA_DOMINO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DOMINO)
	comprada = true

static func gorjeta_domino() -> int:
	return GORJETA_DOMINO if comprada else 0
