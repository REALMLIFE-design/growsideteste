class_name TrempesDoBarrilDoAdego
extends RefCounted

## Fatia 3245: trempes de ferro onde o barril fica firme sobre a pedra

const PRECO_TREMPESBARRIL := 8584
const GORJETA_TREMPESBARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TREMPESBARRIL)
	comprada = true

static func gorjeta_trempesbarril() -> int:
	return GORJETA_TREMPESBARRIL if comprada else 0
