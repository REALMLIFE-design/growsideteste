class_name SamovarDaAdega
extends RefCounted

## Fatia 2395: Samovar de cobre reluzindo na adega e cada visita rendia prata

const PRECO_samovar := 6034
const GORJETA_samovar := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_samovar)
	comprada = true

static func gorjeta_samovar() -> int:
	return GORJETA_samovar if comprada else 0
