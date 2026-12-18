class_name TabuaDeCortarDoBar
extends RefCounted

## Fatia 2188: a tabua de cortar do bar servia o petisco na hora e cada visita rendia prata

const PRECO_TABUA := 5413
const GORJETA_TABUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TABUA)
	comprada = true

static func gorjeta_tabua() -> int:
	return GORJETA_TABUA if comprada else 0
