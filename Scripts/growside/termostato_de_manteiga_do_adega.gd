class_name TermostatoDeManteigaDoAdega
extends RefCounted

## Fatia 3956: Termostato de Manteiga da Adega, O termostato de manteiga da adega controlava a temperatura dos produtos..

const PRECO_TERMOSTATO_MANTEIGA := 9619
const GORJETA_TERMOSTATO_MANTEIGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_MANTEIGA)
	comprada = true

static func gorjeta_termostato_manteiga() -> int:
	return GORJETA_TERMOSTATO_MANTEIGA if comprada else 0
