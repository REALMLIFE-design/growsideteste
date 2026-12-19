class_name TarimbaDoFigoDaEsquina
extends RefCounted

## Fatia 3369: A tarimba da esquina, caixa alta onde o figo mais bonito fica a mostra pra quem passa de onibus.

const PRECO_TARIMBAFIGO := 8956
const GORJETA_TARIMBAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TARIMBAFIGO)
	comprada = true

static func gorjeta_tarimbafigo() -> int:
	return GORJETA_TARIMBAFIGO if comprada else 0
