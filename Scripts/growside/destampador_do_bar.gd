class_name DestampadorDoBar
extends RefCounted

## Fatia 3687: Destampador do Bar, O destampador do bar abria a garrafa da visita com rapidez..

const PRECO_GARRAFA := 9350
const GORJETA_GARRAFA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFA)
	comprada = true

static func gorjeta_garrafa() -> int:
	return GORJETA_GARRAFA if comprada else 0
