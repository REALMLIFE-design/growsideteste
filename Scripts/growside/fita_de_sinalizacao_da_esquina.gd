class_name FitaDeSinalizacaoDaEsquina
extends RefCounted

## Fatia 2324: fita de sinalizacao cercava a obra e cada visita rendia prata

const PRECO_FITASINAL := 5821
const GORJETA_FITASINAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FITASINAL)
	comprada = true

static func gorjeta_fitasinal() -> int:
	return GORJETA_FITASINAL if comprada else 0
