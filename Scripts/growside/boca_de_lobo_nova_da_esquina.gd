class_name BocaDeLoboNovaDaEsquina
extends RefCounted

## Fatia 2604: boca de lobo nova de concreto na curva da esquina

const PRECO_BOCALOBONOVA := 6661
const GORJETA_BOCALOBONOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOCALOBONOVA)
	comprada = true

static func gorjeta_bocalobonova() -> int:
	return GORJETA_BOCALOBONOVA if comprada else 0
