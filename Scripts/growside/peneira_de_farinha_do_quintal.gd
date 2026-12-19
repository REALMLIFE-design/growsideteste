class_name PeneiraDeFarinhaDoQuintal
extends RefCounted

## Fatia 3582: Peneira de Farinha do Quintal, A peneira de farinha do quintal polvilhava o pao da roda de sexta..

const PRECO_FARINHA := 9245
const GORJETA_FARINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FARINHA)
	comprada = true

static func gorjeta_farinha() -> int:
	return GORJETA_FARINHA if comprada else 0
