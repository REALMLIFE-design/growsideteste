class_name LousaDeCardapioDoBar
extends RefCounted

## Fatia 2183: a lousa de cardapio do bar anunciava o dia no giz de sempre e cada visita rendia prata

const PRECO_LOUSACARD := 5398
const GORJETA_LOUSACARD := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LOUSACARD)
	comprada = true

static func gorjeta_lousacard() -> int:
	return GORJETA_LOUSACARD if comprada else 0
