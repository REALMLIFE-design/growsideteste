class_name GeloDeLataDoBar
extends RefCounted

## Fatia 1398: a lata de gelo embaixo do balcão do bar gelava a gelada da tarde e a visita que pescava o gelo com a mão ganhava a fama de dono da caneca mais fria e cada visita rendia prata

const PRECO_GELO := 3043
const GORJETA_GELO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GELO)
	comprada = true

static func gorjeta_gelo() -> int:
	return GORJETA_GELO if comprada else 0
