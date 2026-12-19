class_name ChineloDeDedoDoPonto
extends RefCounted

## Fatia 2512: O chinelo de dedo do ponto, par de uniforme do dono, que acompanha desde a primeira venda ate a ultima reforma.

const PRECO_chindedo := 6385
const GORJETA_chindedo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chindedo)
	comprada = true

static func gorjeta_chindedo() -> int:
	return GORJETA_chindedo if comprada else 0
