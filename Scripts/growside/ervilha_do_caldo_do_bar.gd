class_name ErvilhaDoCaldoDoBar
extends RefCounted

## Fatia 3383: Ervilha seca de molho desde ontem, engrossando o caldo verde do bar de terca-feira.

const PRECO_ERVILHACALDO := 8998
const GORJETA_ERVILHACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ERVILHACALDO)
	comprada = true

static func gorjeta_ervilhacaldo() -> int:
	return GORJETA_ERVILHACALDO if comprada else 0
