class_name AbajurDoBar
extends RefCounted

## Fatia 1633: o abajur do bar iluminava a mesa da última roda da noite e o fregues que sentava no canto do abajur pedia a dose da mesa iluminada e cada visita rendia prata

const PRECO_abajur := 3748
const GORJETA_abajur := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_abajur)
	comprada = true

static func gorjeta_abajur() -> int:
	return GORJETA_abajur if comprada else 0
