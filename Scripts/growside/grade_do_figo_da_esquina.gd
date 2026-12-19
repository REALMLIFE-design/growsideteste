class_name GradeDoFigoDaEsquina
extends RefCounted

## Fatia 3324: A grade de madeira da banca do figo, que sustenta as caixas em degrau pra fregues ver a mercadoria.

const PRECO_GRADEFIGO := 8821
const GORJETA_GRADEFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GRADEFIGO)
	comprada = true

static func gorjeta_gradefigo() -> int:
	return GORJETA_GRADEFIGO if comprada else 0
