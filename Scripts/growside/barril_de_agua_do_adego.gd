class_name BarrilDeAguaDoAdego
extends RefCounted

## Fatia 2840: o barril de agua do adego ficava no fundo da casa com a cuia pendurada e a visita que puxava a agua do barril lavava a poeira da viagem e cada visita rendia prata

const PRECO_BARRILAGUA := 7369
const GORJETA_BARRILAGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARRILAGUA)
	comprada = true

static func gorjeta_barrilagua() -> int:
	return GORJETA_BARRILAGUA if comprada else 0
