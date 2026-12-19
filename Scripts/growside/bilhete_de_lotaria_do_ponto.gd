class_name BilheteDeLotariaDoPonto
extends RefCounted

## Fatia 2502: O bilhete de lotaria pregado no espelho do ponto, comprado a dez anos e nunca conferido por supersticao do dono.

const PRECO_bilhlote := 6355
const GORJETA_bilhlote := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bilhlote)
	comprada = true

static func gorjeta_bilhlote() -> int:
	return GORJETA_bilhlote if comprada else 0
