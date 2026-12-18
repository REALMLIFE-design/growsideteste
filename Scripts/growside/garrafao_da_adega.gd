class_name GarrafãoDaAdega
extends RefCounted

## Fatia 1620: o garrafão da adega guardava o vinho da casa de vinte litros no canto do balcão e o fregues que trazia o vasilhame enchia o garrafão por conta da casa e cada visita rendia prata

const PRECO_garrafao := 3709
const GORJETA_garrafao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_garrafao)
	comprada = true

static func gorjeta_garrafao() -> int:
	return GORJETA_garrafao if comprada else 0
