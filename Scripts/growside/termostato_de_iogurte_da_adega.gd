class_name TermostatoDeIogurteDaAdega
extends RefCounted

## Fatia 4096: Termostato de Iogurte da Adega, O termostato de iogurte da adega foi adicionado ao jogo..

const PRECO_TERMOSTATO_DE_IOGURTE_DA_ADEGA := 9759
const GORJETA_TERMOSTATO_DE_IOGURTE_DA_ADEGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_DE_IOGURTE_DA_ADEGA)
	comprada = true

static func gorjeta_termostato_de_iogurte_da_adega() -> int:
	return GORJETA_TERMOSTATO_DE_IOGURTE_DA_ADEGA if comprada else 0
