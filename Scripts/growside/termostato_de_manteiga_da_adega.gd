class_name TermostatoDeManteigaDaAdega
extends RefCounted

## Fatia 4106: Termostato de Manteiga da Adega, O termostato de manteiga da adega foi adicionado ao jogo..

const PRECO_TERMOSTATO_DE_MANTEIGA_DA_ADEGA := 9769
const GORJETA_TERMOSTATO_DE_MANTEIGA_DA_ADEGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_DE_MANTEIGA_DA_ADEGA)
	comprada = true

static func gorjeta_termostato_de_manteiga_da_adega() -> int:
	return GORJETA_TERMOSTATO_DE_MANTEIGA_DA_ADEGA if comprada else 0
