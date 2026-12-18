class_name PapelDoFigoDaEsquina
extends RefCounted

## Fatia 3194: papel de jornal velho que embrulha o figo pra levar

const PRECO_PAPELFIGO := 8431
const GORJETA_PAPELFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PAPELFIGO)
	comprada = true

static func gorjeta_papelfigo() -> int:
	return GORJETA_PAPELFIGO if comprada else 0
