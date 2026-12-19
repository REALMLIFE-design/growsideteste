class_name TermostatoDeQueijoDoAdegaLote4056
extends RefCounted

## Fatia 4056: Termostato de Queijo da Adega, O termostato de queijo da adega controlava a temperatura dos produtos..

const PRECO_TERMOSTATO_QUEIJO_4056 := 9719
const GORJETA_TERMOSTATO_QUEIJO_4056 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_QUEIJO_4056)
	comprada = true

static func gorjeta_termostato_queijo_4056() -> int:
	return GORJETA_TERMOSTATO_QUEIJO_4056 if comprada else 0
