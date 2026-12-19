class_name GuicheDeEmbarquesDoPonto
extends RefCounted

## Fatia 3914: Guiche de Embarques do Ponto, O guiche de embarques do ponto organizava a fila da linha..

const PRECO_EMBARQUES_GUICHE := 9577
const GORJETA_EMBARQUES_GUICHE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_EMBARQUES_GUICHE)
	comprada = true

static func gorjeta_embarques_guiche() -> int:
	return GORJETA_EMBARQUES_GUICHE if comprada else 0
