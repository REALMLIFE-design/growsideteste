class_name EsteiraDoFigoDaEsquina
extends RefCounted

## Fatia 3289: Uma esteira de tapecaria onde os figos da esquina secam ao sol, doce empanado no fim da tarde.

const PRECO_ESTEIRAFIGO := 8716
const GORJETA_ESTEIRAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTEIRAFIGO)
	comprada = true

static func gorjeta_gorjeta_esteirafigo() -> int:
	return GORJETA_ESTEIRAFIGO if comprada else 0
