class_name FioDePiacavaDoQuintal
extends RefCounted

## Fatia 2546: O fio de piçcava do quintal, amarrado no telhado, que estende roupa e sustenta a chuva com teimosia de nordestino.

const PRECO_fiopiacava := 6487
const GORJETA_fiopiacava := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fiopiacava)
	comprada = true

static func gorjeta_fiopiacava() -> int:
	return GORJETA_fiopiacava if comprada else 0
