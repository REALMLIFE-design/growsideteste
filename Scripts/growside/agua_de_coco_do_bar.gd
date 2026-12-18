class_name AguaDeCocoDoBar
extends RefCounted

## Fatia 1868: a água de coco do bar chegava verde no isopor da entrada e o fregues que pedia a água de coco do bar mandava cortar o topo na hora com o facão e cada visita rendia prata

const PRECO_aguacoco := 4453
const GORJETA_aguacoco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_aguacoco)
	comprada = true

static func gorjeta_aguacoco() -> int:
	return GORJETA_aguacoco if comprada else 0
