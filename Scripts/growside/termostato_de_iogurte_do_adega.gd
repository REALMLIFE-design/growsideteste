class_name TermostatoDeIogurteDoAdega
extends RefCounted

## Fatia 3966: Termostato de Iogurte da Adega, O termostato de iogurte da adega controlava a temperatura dos produtos..

const PRECO_TERMOSTATO_IOGURTE := 9629
const GORJETA_TERMOSTATO_IOGURTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_IOGURTE)
	comprada = true

static func gorjeta_termostato_iogurte() -> int:
	return GORJETA_TERMOSTATO_IOGURTE if comprada else 0
