class_name GrelhaDoBarrilDoAdego
extends RefCounted

## Fatia 3255: grelha que deixa o barril respirar sem entrar bicho

const PRECO_GRELHABARRIL := 8614
const GORJETA_GRELHABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GRELHABARRIL)
	comprada = true

static func gorjeta_grelhabarril() -> int:
	return GORJETA_GRELHABARRIL if comprada else 0
