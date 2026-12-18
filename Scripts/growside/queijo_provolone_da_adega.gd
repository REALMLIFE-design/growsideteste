class_name QueijoProvoloneDaAdega
extends RefCounted

## Fatia 1855: o queijo provolone da adega pendurava na corda do balcão inteiro e o fregues que ralava o queijo provolone da adega pedia a dose pra fechar a conta e cada visita rendia prata

const PRECO_provolone := 4414
const GORJETA_provolone := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_provolone)
	comprada = true

static func gorjeta_provolone() -> int:
	return GORJETA_provolone if comprada else 0
