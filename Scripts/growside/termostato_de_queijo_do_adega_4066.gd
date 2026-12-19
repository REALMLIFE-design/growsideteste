class_name TermostatoDeQueijoDoAdegaLote4066
extends RefCounted

## Fatia 4066: Termostato de Queijo da Adega, O termostato de queijo da adega controlava a temperatura dos produtos..

const PRECO_TERMOSTATO_QUEIJO_4066 := 9729
const GORJETA_TERMOSTATO_QUEIJO_4066 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_QUEIJO_4066)
	comprada = true

static func gorjeta_termostato_queijo_4066() -> int:
	return GORJETA_TERMOSTATO_QUEIJO_4066 if comprada else 0
