class_name EspelhoDoVestiarioDaEsquina
extends RefCounted

## Fatia 3454: Espelho do vestiario, o espelho do vestiario na esquina devolve o olhar da visita e arruma a fantasia do baile.

const PRECO_ESPELHO := 9117
const GORJETA_ESPELHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPELHO)
	comprada = true

static func gorjeta_espelho() -> int:
	return GORJETA_ESPELHO if comprada else 0
