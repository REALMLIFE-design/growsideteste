class_name TorneirinhaDoBarrilDoAdego
extends RefCounted

## Fatia 3215: torneirinha de reposicao que a gente troca so na virada do barril

const PRECO_TORNEIRINHABARRIL := 8494
const GORJETA_TORNEIRINHABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TORNEIRINHABARRIL)
	comprada = true

static func gorjeta_torneirinhabarril() -> int:
	return GORJETA_TORNEIRINHABARRIL if comprada else 0
