class_name DedalDaAdega
extends RefCounted

## Fatia 2405: Dedal de metal na costura da adega e cada visita rendia prata

const PRECO_dedal := 6064
const GORJETA_dedal := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_dedal)
	comprada = true

static func gorjeta_dedal() -> int:
	return GORJETA_dedal if comprada else 0
