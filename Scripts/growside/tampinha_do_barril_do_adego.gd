class_name TampinhaDoBarrilDoAdego
extends RefCounted

## Fatia 3220: tampinha de rolha que tapa a torneira na hora da limpeza

const PRECO_TAMPINHABARRIL := 8509
const GORJETA_TAMPINHABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPINHABARRIL)
	comprada = true

static func gorjeta_tampinhabarril() -> int:
	return GORJETA_TAMPINHABARRIL if comprada else 0
