class_name FeirinhaDoFigoDaEsquina
extends RefCounted

## Fatia 3204: bancada de feirinha que aparece so nos dias de figo maduro

const PRECO_FEIRINHAFIGO := 8461
const GORJETA_FEIRINHAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FEIRINHAFIGO)
	comprada = true

static func gorjeta_feirinhafigo() -> int:
	return GORJETA_FEIRINHAFIGO if comprada else 0
