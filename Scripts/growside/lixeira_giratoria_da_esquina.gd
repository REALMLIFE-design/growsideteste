class_name LixeiraGiratoriaDaEsquina
extends RefCounted

## Fatia 2031: a lixeira giratoria da esquina girou na rodada do fim de tarde com o eixo engraxado de sempre e a molecada que disputou quem acertava a lixeira giratoria da esquina e cada visita rendia prata

const PRECO_LIXEIRAGIRATORIA := 4942
const GORJETA_LIXEIRAGIRATORIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIXEIRAGIRATORIA)
	comprada = true

static func gorjeta_lixeiragiratoria() -> int:
	return GORJETA_LIXEIRAGIRATORIA if comprada else 0
