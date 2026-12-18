class_name TampaDeBarricaDaAdega
extends RefCounted

## Fatia 2430: A tampa de barrica que virou mesinha de apoio na adega, cheia de marcas de copo e de historias que ninguem confessa.

const PRECO_tampabarr := 6139
const GORJETA_tampabarr := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tampabarr)
	comprada = true

static func gorjeta_tampabarr() -> int:
	return GORJETA_tampabarr if comprada else 0
