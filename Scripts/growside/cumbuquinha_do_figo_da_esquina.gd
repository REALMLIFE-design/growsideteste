class_name CumbuquinhaDoFigoDaEsquina
extends RefCounted

## Fatia 3219: cumbuquinha onde o figo doce fica de brinde pra criança

const PRECO_CUMBUQUINHAFIGO := 8506
const GORJETA_CUMBUQUINHAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUMBUQUINHAFIGO)
	comprada = true

static func gorjeta_cumbuquinhafigo() -> int:
	return GORJETA_CUMBUQUINHAFIGO if comprada else 0
