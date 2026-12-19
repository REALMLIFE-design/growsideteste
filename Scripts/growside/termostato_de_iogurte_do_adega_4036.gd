class_name TermostatoDeIogurteDoAdegaLote4036
extends RefCounted

## Fatia 4036: Termostato de Iogurte da Adega, O termostato de iogurte da adega controlava a temperatura dos produtos..

const PRECO_TERMOSTATO_IOGURTE_4036 := 9699
const GORJETA_TERMOSTATO_IOGURTE_4036 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_IOGURTE_4036)
	comprada = true

static func gorjeta_termostato_iogurte_4036() -> int:
	return GORJETA_TERMOSTATO_IOGURTE_4036 if comprada else 0
