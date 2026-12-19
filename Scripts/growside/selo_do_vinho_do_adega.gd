class_name SeloDoVinhoDoAdega
extends RefCounted

## Fatia 3414: Selo do vinho, o selo de cera do vinho de casa lacrava a garrafa reservada pro fregues de longa data.

const PRECO_SELOVINHO := 9077
const GORJETA_SELOVINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SELOVINHO)
	comprada = true

static func gorjeta_selovinho() -> int:
	return GORJETA_SELOVINHO if comprada else 0
