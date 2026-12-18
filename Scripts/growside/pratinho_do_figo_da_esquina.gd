class_name PratinhoDoFigoDaEsquina
extends RefCounted

## Fatia 3199: pratinho de amostra onde o fregues prova o figo antes de comprar

const PRECO_PRATINHOFIGO := 8446
const GORJETA_PRATINHOFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATINHOFIGO)
	comprada = true

static func gorjeta_pratinhofigo() -> int:
	return GORJETA_PRATINHOFIGO if comprada else 0
