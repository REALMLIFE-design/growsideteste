class_name BancoDeToraDoQuintal
extends RefCounted

## Fatia 2661: o banco de tora do quintal cortado de uma unica madeira, banco de rodizio e de historias sem fim

const PRECO_BANCOTORA := 6832
const GORJETA_BANCOTORA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCOTORA)
	comprada = true

static func gorjeta_bancotora() -> int:
	return GORJETA_BANCOTORA if comprada else 0
