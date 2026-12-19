class_name TermohigrigrafoDoAdega
extends RefCounted

## Fatia 3725: Termohigrigrafo da Adega, O termohigrigrafo da adega registrava temperatura e umidade do salao..

const PRECO_CLIMA := 9388
const GORJETA_CLIMA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CLIMA)
	comprada = true

static func gorjeta_clima() -> int:
	return GORJETA_CLIMA if comprada else 0
