class_name TesouraDoCabeleireiroDoBar
extends RefCounted

## Fatia 3457: Tesoura do cabeleireiro, a tesoura do cabeleireiro no bar cortava o cabelo da roda e abria conversa de pente.

const PRECO_TESOURA := 9120
const GORJETA_TESOURA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TESOURA)
	comprada = true

static func gorjeta_tesoura() -> int:
	return GORJETA_TESOURA if comprada else 0
