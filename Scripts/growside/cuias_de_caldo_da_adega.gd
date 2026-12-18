class_name CuiasDeCaldoDaAdega
extends RefCounted

## Fatia 2615: cuias pequenas servindo caldo verde na mesa da adega

const PRECO_CUIASCALDO := 6694
const GORJETA_CUIASCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUIASCALDO)
	comprada = true

static func gorjeta_cuiascaldo() -> int:
	return GORJETA_CUIASCALDO if comprada else 0
