class_name MesaDoBarrilDoAdego
extends RefCounted

## Fatia 3225: mesa estreita onde o barril descansa longe da parede

const PRECO_MESABARRIL := 8524
const GORJETA_MESABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MESABARRIL)
	comprada = true

static func gorjeta_mesabarril() -> int:
	return GORJETA_MESABARRIL if comprada else 0
