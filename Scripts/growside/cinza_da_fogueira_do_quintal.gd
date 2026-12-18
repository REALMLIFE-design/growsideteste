class_name CinzaDaFogueiraDoQuintal
extends RefCounted

## Fatia 2601: rastro de cinza da fogueira de sao joao no quintal

const PRECO_CINZFOGUEIRA := 6652
const GORJETA_CINZFOGUEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CINZFOGUEIRA)
	comprada = true

static func gorjeta_cinzfogueira() -> int:
	return GORJETA_CINZFOGUEIRA if comprada else 0
