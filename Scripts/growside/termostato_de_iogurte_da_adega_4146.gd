class_name TermostatoDeIogurteDaAdegaLote4146
extends RefCounted

## Fatia 4146: Termostato de Iogurte da Adega, O termostato de iogurte da adega foi adicionado ao jogo..

const PRECO_TERMOSTATO_DE_IOGURTE_DA_ADEGA_4146 := 9809
const GORJETA_TERMOSTATO_DE_IOGURTE_DA_ADEGA_4146 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_DE_IOGURTE_DA_ADEGA_4146)
	comprada = true

static func gorjeta_termostato_de_iogurte_da_adega_4146() -> int:
	return GORJETA_TERMOSTATO_DE_IOGURTE_DA_ADEGA_4146 if comprada else 0
