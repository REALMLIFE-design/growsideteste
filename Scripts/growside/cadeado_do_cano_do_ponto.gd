class_name CadeadoDoCanoDoPonto
extends RefCounted

## Fatia 3479: Cadeado do cano, o cadeado do cano no ponto trancava o encanamento e evitava vazamento na casa.

const PRECO_CANO := 9142
const GORJETA_CANO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANO)
	comprada = true

static func gorjeta_cano() -> int:
	return GORJETA_CANO if comprada else 0
