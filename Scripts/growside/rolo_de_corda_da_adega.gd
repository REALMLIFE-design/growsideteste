class_name RoloDeCordaDaAdega
extends RefCounted

## Fatia 2085: o rolo de corda da adega amarrou o carregamento do caminhão com a fibra solta de sempre e o fregues que cortou a corda do rolo de corda da adega e cada visita rendia prata

const PRECO_ROLOCORDA := 5104
const GORJETA_ROLOCORDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLOCORDA)
	comprada = true

static func gorjeta_rolocorda() -> int:
	return GORJETA_ROLOCORDA if comprada else 0
