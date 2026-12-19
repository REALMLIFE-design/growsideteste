class_name TermostatoDeQueijoDoAdegaLote4076
extends RefCounted

## Fatia 4076: Termostato de Queijo da Adega, O termostato de queijo da adega controlava a temperatura dos produtos..

const PRECO_TERMOSTATO_QUEIJO_4076 := 9739
const GORJETA_TERMOSTATO_QUEIJO_4076 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_QUEIJO_4076)
	comprada = true

static func gorjeta_termostato_queijo_4076() -> int:
	return GORJETA_TERMOSTATO_QUEIJO_4076 if comprada else 0
