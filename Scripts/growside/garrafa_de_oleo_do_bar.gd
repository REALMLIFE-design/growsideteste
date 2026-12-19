class_name GarrafaDeOleoDoBar
extends RefCounted

## Fatia 3440: Garrafa de oleo, a garrafa de oleo no bar fritava o petisco da noite e cheirava cozinha de boteco.

const PRECO_OLEO := 9103
const GORJETA_OLEO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_OLEO)
	comprada = true

static func gorjeta_oleo() -> int:
	return GORJETA_OLEO if comprada else 0
