class_name TermostatoDeCoalhoDaAdegaLote4176
extends RefCounted

## Fatia 4176: Termostato de Coalho da Adega, O termostato de coalho da adega foi adicionado ao jogo..

const PRECO_TERMOSTATO_DE_COALHO_DA_ADEGA := 9839
const GORJETA_TERMOSTATO_DE_COALHO_DA_ADEGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_DE_COALHO_DA_ADEGA)
	comprada = true

static func gorjeta_termostato_de_coalho_da_adega() -> int:
	return GORJETA_TERMOSTATO_DE_COALHO_DA_ADEGA if comprada else 0
