class_name TermostatoDeManteigaDoAdegaLote4046
extends RefCounted

## Fatia 4046: Termostato de Manteiga da Adega, O termostato de manteiga da adega controlava a temperatura dos produtos..

const PRECO_TERMOSTATO_MANTEIGA_4046 := 9709
const GORJETA_TERMOSTATO_MANTEIGA_4046 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_MANTEIGA_4046)
	comprada = true

static func gorjeta_termostato_manteiga_4046() -> int:
	return GORJETA_TERMOSTATO_MANTEIGA_4046 if comprada else 0
