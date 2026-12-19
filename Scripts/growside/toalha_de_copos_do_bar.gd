class_name ToalhaDeCoposDoBar
extends RefCounted

## Fatia 2513: A toalha de copos do bar, pendurada no balcao, que enxuga vidro e ainda escuta metade das historias da noite.

const PRECO_toalcopos := 6388
const GORJETA_toalcopos := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_toalcopos)
	comprada = true

static func gorjeta_toalcopos() -> int:
	return GORJETA_toalcopos if comprada else 0
