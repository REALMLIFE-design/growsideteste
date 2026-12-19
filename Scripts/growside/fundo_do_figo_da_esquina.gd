class_name FundoDoFigoDaEsquina
extends RefCounted

## Fatia 3319: O fundo da banca do figo, onde os ultimos frutos descansam no fim da feira, quase doados.

const PRECO_FUNDOFIGO := 8806
const GORJETA_FUNDOFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FUNDOFIGO)
	comprada = true

static func gorjeta_fundofigo() -> int:
	return GORJETA_FUNDOFIGO if comprada else 0
