class_name CanecaDeAluminioDoBar
extends RefCounted

## Fatia 2663: a caneca de aluminio do barril do bar, amassada de tanto cair mas nunca deixou de servir a cerveja

const PRECO_CANECAALU := 6838
const GORJETA_CANECAALU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANECAALU)
	comprada = true

static func gorjeta_canecaalu() -> int:
	return GORJETA_CANECAALU if comprada else 0
