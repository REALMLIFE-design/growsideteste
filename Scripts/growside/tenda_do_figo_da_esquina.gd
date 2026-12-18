class_name TendaDoFigoDaEsquina
extends RefCounted

## Fatia 3354: A tenda de lona azul da esquina, sombra que protege o figo e o feirante do sol das dez.

const PRECO_TENDAFIGO := 8911
const GORJETA_TENDAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TENDAFIGO)
	comprada = true

static func gorjeta_tendafigo() -> int:
	return GORJETA_TENDAFIGO if comprada else 0
