class_name TermostatoDeQueijoDaAdega
extends RefCounted

## Fatia 4086: Termostato de Queijo da Adega, O termostato de queijo da adega foi adicionado ao jogo..

const PRECO_TERMOSTATO_DE_QUEIJO_DA_ADEGA := 9749
const GORJETA_TERMOSTATO_DE_QUEIJO_DA_ADEGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_DE_QUEIJO_DA_ADEGA)
	comprada = true

static func gorjeta_termostato_de_queijo_da_adega() -> int:
	return GORJETA_TERMOSTATO_DE_QUEIJO_DA_ADEGA if comprada else 0
