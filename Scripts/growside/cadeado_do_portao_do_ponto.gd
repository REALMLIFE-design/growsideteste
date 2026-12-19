class_name CadeadoDoPortaoDoPonto
extends RefCounted

## Fatia 3509: Cadeado do portao, o cadeado do portao no ponto trancava a entrada e protegia a casa.

const PRECO_PORTAO := 9172
const GORJETA_PORTAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTAO)
	comprada = true

static func gorjeta_portao() -> int:
	return GORJETA_PORTAO if comprada else 0
