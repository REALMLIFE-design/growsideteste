class_name TabuinhaDoFigoDaEsquina
extends RefCounted

## Fatia 3239: tabuinha onde se anota o preço do figo giz no dia

const PRECO_TABUINHAFIGO := 8566
const GORJETA_TABUINHAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TABUINHAFIGO)
	comprada = true

static func gorjeta_tabuinhafigo() -> int:
	return GORJETA_TABUINHAFIGO if comprada else 0
