class_name LastroDoFigoDaEsquina
extends RefCounted

## Fatia 3334: O lastro de tijolo embaixo da banca do figo, pra mesa nao dançar quando a rua fica cheia.

const PRECO_LASTROFIGO := 8851
const GORJETA_LASTROFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LASTROFIGO)
	comprada = true

static func gorjeta_lastrofigo() -> int:
	return GORJETA_LASTROFIGO if comprada else 0
