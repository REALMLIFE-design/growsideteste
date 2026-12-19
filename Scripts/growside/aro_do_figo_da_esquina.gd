class_name AroDoFigoDaEsquina
extends RefCounted

## Fatia 3314: O aro de ferro da banca do figo, segurando a lona nas manhas de vento da esquina.

const PRECO_AROFIGO := 8791
const GORJETA_AROFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AROFIGO)
	comprada = true

static func gorjeta_arofigo() -> int:
	return GORJETA_AROFIGO if comprada else 0
