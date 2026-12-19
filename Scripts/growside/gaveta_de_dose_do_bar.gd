class_name GavetaDeDoseDoBar
extends RefCounted

## Fatia 2438: A gaveta de dose do balcao, que abre com o rangido de sempre e guarda os copos de dose reservados pros fregueses da antiga.

const PRECO_gavadose := 6163
const GORJETA_gavadose := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gavadose)
	comprada = true

static func gorjeta_gavadose() -> int:
	return GORJETA_gavadose if comprada else 0
