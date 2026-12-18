class_name ChapaDoBarrilDoAdego
extends RefCounted

## Fatia 3265: chapa de reposição que tapa a duela que rachou no frio

const PRECO_CHAPABARRIL := 8644
const GORJETA_CHAPABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHAPABARRIL)
	comprada = true

static func gorjeta_chapabarril() -> int:
	return GORJETA_CHAPABARRIL if comprada else 0
