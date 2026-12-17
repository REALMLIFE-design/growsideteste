class_name BoleadeirasDaPlaca
extends RefCounted

const PRECO_BOLEADEIRAS := 1747
const GORJETA_BOLEADEIRAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOLEADEIRAS)
	comprada = true

static func gorjeta_boleadeiras() -> int:
	return GORJETA_BOLEADEIRAS if comprada else 0
