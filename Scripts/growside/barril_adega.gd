extends RefCounted
class_name BarrilDaAdega

## Fatia 596: o barril de carvalho que descansa
## no porao da adega, comprado por R$646: cada
## visita rende +R$11 do fregues que voltou
## pelo cheiro da madeira.

const PRECO_BARRIL := 646
const GORJETA_BARRIL := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BARRIL):
		return false
	comprada = true
	return true

static func gorjeta_barril() -> int:
	if comprada:
		return GORJETA_BARRIL
	return 0
