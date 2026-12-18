class_name TabuleiroDaAdega
extends RefCounted

## Fatia 2580: O tabuleiro da adega, de madeira clara, que traz bolo, quentao e visita que fica ate tarde.

const PRECO_tabuleiro := 6589
const GORJETA_tabuleiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tabuleiro)
	comprada = true

static func gorjeta_tabuleiro() -> int:
	return GORJETA_tabuleiro if comprada else 0
