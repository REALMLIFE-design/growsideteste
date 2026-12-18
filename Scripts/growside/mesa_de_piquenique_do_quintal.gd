class_name MesaDePiqueniqueDoQuintal
extends RefCounted

## Fatia 2626: mesa de piquenique onde o almoço de domingo vira festa

const PRECO_MESAPIQUE := 6727
const GORJETA_MESAPIQUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MESAPIQUE)
	comprada = true

static func gorjeta_mesapique() -> int:
	return GORJETA_MESAPIQUE if comprada else 0
