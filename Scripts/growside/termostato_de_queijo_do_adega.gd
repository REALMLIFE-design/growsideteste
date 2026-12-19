class_name TermostatoDeQueijoDoAdega
extends RefCounted

## Fatia 4026: Termostato de Queijo da Adega, O termostato de queijo da adega controlava a temperatura dos produtos..

const PRECO_TERMOSTATO_QUEIJO := 9689
const GORJETA_TERMOSTATO_QUEIJO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_QUEIJO)
	comprada = true

static func gorjeta_termostato_queijo() -> int:
	return GORJETA_TERMOSTATO_QUEIJO if comprada else 0
