class_name TermostatoDeRicotaDoAdega
extends RefCounted

## Fatia 4006: Termostato de Ricota da Adega, O termostato de ricota da adega controlava a temperatura dos produtos..

const PRECO_TERMOSTATO_RICOTA := 9669
const GORJETA_TERMOSTATO_RICOTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_RICOTA)
	comprada = true

static func gorjeta_termostato_ricota() -> int:
	return GORJETA_TERMOSTATO_RICOTA if comprada else 0
