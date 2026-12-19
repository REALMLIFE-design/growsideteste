class_name CovaDaGraviolaDoQuintal
extends RefCounted

## Fatia 3211: graviola do quintal que rende suco pro bar do tio a semana inteira

const PRECO_COVAGRAVIOLA := 8482
const GORJETA_COVAGRAVIOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAGRAVIOLA)
	comprada = true

static func gorjeta_covagraviola() -> int:
	return GORJETA_COVAGRAVIOLA if comprada else 0
