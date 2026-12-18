class_name ProvoloneDaAdega
extends RefCounted

## Fatia 1830: o provolone da adega grelhava na chapa da entrada e o fregues que puxava o provolone da adega pedia a dose da casa pra fechar a rodada e cada visita rendia prata

const PRECO_provolone := 4339
const GORJETA_provolone := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_provolone)
	comprada = true

static func gorjeta_provolone() -> int:
	return GORJETA_provolone if comprada else 0
