class_name GarrafãoDeVinhoDaAdega
extends RefCounted

## Fatia 1545: o garrafão de vinho da adega sustentava a mesa de domingo e o fregues que enchia a garrafa no garrafão voltava com a família e cada visita rendia prata

const PRECO_garrafao := 3484
const GORJETA_garrafao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_garrafao)
	comprada = true

static func gorjeta_garrafao() -> int:
	return GORJETA_garrafao if comprada else 0
