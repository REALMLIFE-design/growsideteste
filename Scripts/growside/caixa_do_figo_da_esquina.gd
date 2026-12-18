class_name CaixaDoFigoDaEsquina
extends RefCounted

## Fatia 3299: A caixa de madeira onde os figos chegam da feira, tampa de tabela que vira banqueta na hora do rush.

const PRECO_CAXAFIGO := 8746
const GORJETA_CAXAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAXAFIGO)
	comprada = true

static func gorjeta_caxafigo() -> int:
	return GORJETA_CAXAFIGO if comprada else 0
