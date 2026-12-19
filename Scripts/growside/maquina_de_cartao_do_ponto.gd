class_name MáquinaDeCartãoDoPonto
extends RefCounted

## Fatia 1542: a máquina de cartão do ponto aproximava o freguês que andava sem trocado e a visita que passava o cartão voltava na próxima semana e cada visita rendia prata

const PRECO_maquinacartao := 3475
const GORJETA_maquinacartao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_maquinacartao)
	comprada = true

static func gorjeta_maquinacartao() -> int:
	return GORJETA_maquinacartao if comprada else 0
