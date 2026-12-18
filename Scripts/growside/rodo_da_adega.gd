class_name RodoDaAdega
extends RefCounted

## Fatia 1730: o rodo da adega limpava o piso do balcão depois da rodada e o fregues que via o rodo da adega passar sabia que a casa fechava em ponto e cada visita rendia prata

const PRECO_rodo := 4039
const GORJETA_rodo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_rodo)
	comprada = true

static func gorjeta_rodo() -> int:
	return GORJETA_rodo if comprada else 0
