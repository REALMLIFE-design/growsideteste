class_name CestoDePaoDeMilhoDoForno
extends RefCounted

## Fatia 3507: Cesto de pao de milho do forno, o cesto de pao de milho do forno guardava o pao quentinho e cheirava padaria.

const PRECO_FORNO := 9170
const GORJETA_FORNO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORNO)
	comprada = true

static func gorjeta_forno() -> int:
	return GORJETA_FORNO if comprada else 0
