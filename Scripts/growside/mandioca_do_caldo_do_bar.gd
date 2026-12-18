class_name MandiocaDoCaldoDoBar
extends RefCounted

## Fatia 3378: Mandioca em pedaço no caldo do bar, raiz que engrossa o caldo e sustenta o almoço da obra.

const PRECO_MANDIOCACALDO := 8983
const GORJETA_MANDIOCACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MANDIOCACALDO)
	comprada = true

static func gorjeta_mandiocacaldo() -> int:
	return GORJETA_MANDIOCACALDO if comprada else 0
