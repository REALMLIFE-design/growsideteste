class_name BueiroDaEsquina
extends RefCounted

## Fatia 1669: o bueiro da esquina levava o aguaceiro da tarde sem alagar a calçada e a visita que passava pelo bueiro da esquina cruzava a rua de sapato seco e cada visita rendia prata

const PRECO_bueiro := 3856
const GORJETA_bueiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bueiro)
	comprada = true

static func gorjeta_bueiro() -> int:
	return GORJETA_bueiro if comprada else 0
