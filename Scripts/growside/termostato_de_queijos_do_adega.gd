class_name TermostatoDeQueijosDoAdega
extends RefCounted

## Fatia 3906: Termostato de Queijos da Adega, O termostato de queijos da adega controlava a temperatura da cava..

const PRECO_QUEIJOS := 9569
const GORJETA_QUEIJOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUEIJOS)
	comprada = true

static func gorjeta_queijos() -> int:
	return GORJETA_QUEIJOS if comprada else 0
