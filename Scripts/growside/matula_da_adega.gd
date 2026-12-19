class_name MatulaDaAdega
extends RefCounted

## Fatia 1865: a matula da adega chegava embrulhada no pano xadrez da tarde e o fregues que abria a matula da adega dividia o poço do almoço com o caixeiro e cada visita rendia prata

const PRECO_matula := 4444
const GORJETA_matula := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_matula)
	comprada = true

static func gorjeta_matula() -> int:
	return GORJETA_matula if comprada else 0
