class_name RoloDeMassaDaAdega
extends RefCounted

## Fatia 1360: o rolo de madeira gasto na bancada da adega abria a massa da pastel do dia e o fregues que ouvia o rolo no rolo já pedia dois quentes e cada visita rendia prata

const PRECO_ROLO := 2929
const GORJETA_ROLO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLO)
	comprada = true

static func gorjeta_rolo() -> int:
	return GORJETA_ROLO if comprada else 0
