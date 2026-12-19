class_name TermostatoDeLeiteDoAdega
extends RefCounted

## Fatia 3936: Termostato de Leite da Adega, O termostato de leite da adega controlava a temperatura dos produtos..

const PRECO_TERMOSTATO_LEITE := 9599
const GORJETA_TERMOSTATO_LEITE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_LEITE)
	comprada = true

static func gorjeta_termostato_leite() -> int:
	return GORJETA_TERMOSTATO_LEITE if comprada else 0
