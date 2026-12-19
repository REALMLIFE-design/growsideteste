class_name GeladeiraDeCervejaDoBar
extends RefCounted

## Fatia 1993: a geladeira de cerveja do bar zumbia no canto do balcão com o vidro embaçado de sempre e o fregues que abriu a geladeira de cerveja do bar achou a última garrafa gelada e cada visita rendia prata

const PRECO_GELADEIRACERVEJA := 4828
const GORJETA_GELADEIRACERVEJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GELADEIRACERVEJA)
	comprada = true

static func gorjeta_geladeiracerveja() -> int:
	return GORJETA_GELADEIRACERVEJA if comprada else 0
