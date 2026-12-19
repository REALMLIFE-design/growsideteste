class_name GavetaDeEspeciariasDaAdega
extends RefCounted

## Fatia 2350: gaveta de especiarias cheirava a erva doce e cada visita rendia prata

const PRECO_GAVESPICE := 5899
const GORJETA_GAVESPICE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAVESPICE)
	comprada = true

static func gorjeta_gavespice() -> int:
	return GORJETA_GAVESPICE if comprada else 0
