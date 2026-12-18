class_name BicaDoBarrilDoAdego
extends RefCounted

## Fatia 3180: bica nova que nao pinga uma gota fora do copo

const PRECO_BICABARRIL := 8389
const GORJETA_BICABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BICABARRIL)
	comprada = true

static func gorjeta_bicabarril() -> int:
	return GORJETA_BICABARRIL if comprada else 0
