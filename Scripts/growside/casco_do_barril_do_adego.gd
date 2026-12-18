class_name CascoDoBarrilDoAdego
extends RefCounted

## Fatia 3275: casco de rolha que protege a torneira na hora de arrastar

const PRECO_CASCOBARRIL := 8674
const GORJETA_CASCOBARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CASCOBARRIL)
	comprada = true

static func gorjeta_cascobarril() -> int:
	return GORJETA_CASCOBARRIL if comprada else 0
