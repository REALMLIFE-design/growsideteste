class_name GarrafaoDeVidroDaAdega
extends RefCounted

## Fatia 1300: o garrafão de vidro de vinte litros no balcão da adega mostrava a cor da cana da semana e o fregues olhava a cor e pedia a dose da semana e cada visita rendia prata

const PRECO_GARRAFAO := 2749
const GORJETA_GARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFAO)
	comprada = true

static func gorjeta_garrafao() -> int:
	return GORJETA_GARRAFAO if comprada else 0
