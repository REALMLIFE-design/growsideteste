class_name BarrilDeCervejaDaAdega
extends RefCounted

## Fatia 2150: o barril de cerveja da adega gelava a chope da noite no porão de sempre e cada visita rendia prata

const PRECO_BARRILCERV := 5299
const GORJETA_BARRILCERV := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARRILCERV)
	comprada = true

static func gorjeta_barrilcerv() -> int:
	return GORJETA_BARRILCERV if comprada else 0
