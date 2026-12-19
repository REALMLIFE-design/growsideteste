class_name PeneiraDeAreiaDoQuintal
extends RefCounted

## Fatia 3908: Peneira de Areia do Quintal, A peneira de areia do quintal preparava o solo das plantas..

const PRECO_AREIA := 9571
const GORJETA_AREIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AREIA)
	comprada = true

static func gorjeta_areia() -> int:
	return GORJETA_AREIA if comprada else 0
