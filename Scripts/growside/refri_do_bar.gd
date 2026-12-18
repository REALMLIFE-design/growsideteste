class_name RefriDoBar
extends RefCounted

## Fatia 1813: o refri do bar gelava na casinha de isopor atrás do balcão e a molecada que pedia o refri do bar juntava as tampinhas pra coleção e cada visita rendia prata

const PRECO_refri := 4288
const GORJETA_refri := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_refri)
	comprada = true

static func gorjeta_refri() -> int:
	return GORJETA_refri if comprada else 0
