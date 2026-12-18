class_name GeladeiraDoBar
extends RefCounted

## Fatia 1249: a geladeira branca do bar mantinha a gelada no ponto certo e a visita abria a porta e ja sentia o ar gelado e ficava mais uma e cada visita rendia prata

const PRECO_GELADEIRA := 2608
const GORJETA_GELADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GELADEIRA)
	comprada = true

static func gorjeta_geladeira() -> int:
	return GORJETA_GELADEIRA if comprada else 0
