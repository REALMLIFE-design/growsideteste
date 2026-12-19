class_name TermostatoDeRicotaDoAdegaLote4016
extends RefCounted

## Fatia 4016: Termostato de Ricota da Adega, O termostato de ricota da adega controlava a temperatura dos produtos..

const PRECO_TERMOSTATO_RICOTA_4016 := 9679
const GORJETA_TERMOSTATO_RICOTA_4016 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_RICOTA_4016)
	comprada = true

static func gorjeta_termostato_ricota_4016() -> int:
	return GORJETA_TERMOSTATO_RICOTA_4016 if comprada else 0
