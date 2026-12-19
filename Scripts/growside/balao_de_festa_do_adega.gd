class_name BalaoDeFestaDoAdega
extends RefCounted

## Fatia 3606: Balao de Festa da Adega, O balao de festa da adega decorava o salao para o aniversario da dona..

const PRECO_FESTA := 9269
const GORJETA_FESTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FESTA)
	comprada = true

static func gorjeta_festa() -> int:
	return GORJETA_FESTA if comprada else 0
