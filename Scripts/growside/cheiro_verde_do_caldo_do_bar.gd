class_name CheiroVerdeDoCaldoDoBar
extends RefCounted

## Fatia 3353: Cebolinha com coentro picados juntos, o cheiro-verde do caldo do bar que abre o apetite da rua.

const PRECO_CHEIROVERDECALDO := 8908
const GORJETA_CHEIROVERDECALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHEIROVERDECALDO)
	comprada = true

static func gorjeta_cheiroverdecaldo() -> int:
	return GORJETA_CHEIROVERDECALDO if comprada else 0
