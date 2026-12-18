class_name FunilDeLataDaAdega
extends RefCounted

## Fatia 2550: O funil de lata da adega, amassado na boca, que trasfega cachaca sem derramar uma gota sequer.

const PRECO_funillata := 6499
const GORJETA_funillata := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_funillata)
	comprada = true

static func gorjeta_funillata() -> int:
	return GORJETA_funillata if comprada else 0
