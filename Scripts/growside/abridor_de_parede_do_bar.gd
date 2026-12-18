class_name AbridorDeParedeDoBar
extends RefCounted

## Fatia 1283: o abridor parafusado na porta do bar abria a gelada com um estalo e o som do estalo chamava o próximo da fila e cada visita rendia prata

const PRECO_ABRIDOR := 2698
const GORJETA_ABRIDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ABRIDOR)
	comprada = true

static func gorjeta_abridor() -> int:
	return GORJETA_ABRIDOR if comprada else 0
