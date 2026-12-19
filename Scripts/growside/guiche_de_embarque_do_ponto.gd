class_name GuicheDeEmbarqueDoPonto
extends RefCounted

## Fatia 3894: Guiche de Embarque do Ponto, O guiche de embarque do ponto organizava a fila da linha..

const PRECO_EMBARQUE_GUICHE := 9557
const GORJETA_EMBARQUE_GUICHE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_EMBARQUE_GUICHE)
	comprada = true

static func gorjeta_embarque_guiche() -> int:
	return GORJETA_EMBARQUE_GUICHE if comprada else 0
