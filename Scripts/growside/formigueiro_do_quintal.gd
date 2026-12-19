class_name FormigueiroDoQuintal
extends RefCounted

## Fatia 2671: o formigueiro do quintal que ninguem tinha coragem de mexer, cidade subterranea que cortava a trilha

const PRECO_FORMIGUEIRO := 6862
const GORJETA_FORMIGUEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORMIGUEIRO)
	comprada = true

static func gorjeta_formigueiro() -> int:
	return GORJETA_FORMIGUEIRO if comprada else 0
