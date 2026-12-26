class_name TermostatoDeCremeDaAdegaLote4156
extends RefCounted

## Fatia 4156: Termostato de Creme da Adega, O termostato de creme da adega foi adicionado ao jogo..

const PRECO_TERMOSTATO_DE_CREME_DA_ADEGA := 9819
const GORJETA_TERMOSTATO_DE_CREME_DA_ADEGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_DE_CREME_DA_ADEGA)
	comprada = true

static func gorjeta_termostato_de_creme_da_adega() -> int:
	return GORJETA_TERMOSTATO_DE_CREME_DA_ADEGA if comprada else 0
