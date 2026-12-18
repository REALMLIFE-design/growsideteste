class_name CenouraDoCaldoDoBar
extends RefCounted

## Fatia 3368: Cenoura ralada no caldo do bar, doce de terra que da cor de sol ao caldo amarelo.

const PRECO_CENOURACALDO := 8953
const GORJETA_CENOURACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CENOURACALDO)
	comprada = true

static func gorjeta_cenouracaldo() -> int:
	return GORJETA_CENOURACALDO if comprada else 0
