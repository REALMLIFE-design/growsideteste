class_name ChaleDeFundoDoQuintal
extends RefCounted

## Fatia 2516: O chale de fundo do quintal, de madeira e telha de amianto, que ja foi quarto, depósito e hoje e cantinho de cafe.

const PRECO_chalefundo := 6397
const GORJETA_chalefundo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chalefundo)
	comprada = true

static func gorjeta_chalefundo() -> int:
	return GORJETA_chalefundo if comprada else 0
