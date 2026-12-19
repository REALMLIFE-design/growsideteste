class_name GarrafaDeVinhoDoAdega
extends RefCounted

## Fatia 3681: Garrafa de Vinho da Adega, A garrafa de vinho da adega envelhecia no tono para a ocumpiao especial..

const PRECO_GARRAFA := 9344
const GORJETA_GARRAFA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFA)
	comprada = true

static func gorjeta_garrafa() -> int:
	return GORJETA_GARRAFA if comprada else 0
