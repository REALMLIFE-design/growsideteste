class_name TermostatoDeQueijoDaAdegaLote4136
extends RefCounted

## Fatia 4136: Termostato de Queijo da Adega, O termostato de queijo da adega foi adicionado ao jogo..

const PRECO_TERMOSTATO_DE_QUEIJO_DA_ADEGA_4136 := 9799
const GORJETA_TERMOSTATO_DE_QUEIJO_DA_ADEGA_4136 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_DE_QUEIJO_DA_ADEGA_4136)
	comprada = true

static func gorjeta_termostato_de_queijo_da_adega_4136() -> int:
	return GORJETA_TERMOSTATO_DE_QUEIJO_DA_ADEGA_4136 if comprada else 0
