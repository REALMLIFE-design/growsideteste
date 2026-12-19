class_name TermostatoDeRicotaDaAdega
extends RefCounted

## Fatia 4116: Termostato de Ricota da Adega, O termostato de ricota da adega foi adicionado ao jogo..

const PRECO_TERMOSTATO_DE_RICOTA_DA_ADEGA := 9779
const GORJETA_TERMOSTATO_DE_RICOTA_DA_ADEGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TERMOSTATO_DE_RICOTA_DA_ADEGA)
	comprada = true

static func gorjeta_termostato_de_ricota_da_adega() -> int:
	return GORJETA_TERMOSTATO_DE_RICOTA_DA_ADEGA if comprada else 0
