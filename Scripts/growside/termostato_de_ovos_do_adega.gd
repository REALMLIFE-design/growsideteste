class_name TermostatoDeOvosDoAdega
extends RefCounted

## Fatia 3976: Termostato de Ovos da Adega, O termostato de ovos da adega controlava a temperatura dos produtos..

const PRECO_TERMOSTATO_OVOS := 9639
const GORJETA_TERMOSTATO_OVOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_OVOS)
	comprada = true

static func gorjeta_termostato_ovos() -> int:
	return GORJETA_TERMOSTATO_OVOS if comprada else 0
