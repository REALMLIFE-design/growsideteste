class_name PortaRetratoDoPonto
extends RefCounted

## Fatia 2562: O porta retrato do ponto, com foto de familia de outro dono, que ninguem tira e todo mundo cura.

const PRECO_portretr := 6535
const GORJETA_portretr := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_portretr)
	comprada = true

static func gorjeta_portretr() -> int:
	return GORJETA_portretr if comprada else 0
