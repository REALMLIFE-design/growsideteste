class_name CaixaDaguaDoQuintal
extends RefCounted

## Fatia 2036: a caixa d agua do quintal segurou a reserva da casa com a tampa azul de sempre e a visita que subiu ver a caixa d agua do quintal e cada visita rendia prata

const PRECO_CAIXADAGUA := 4957
const GORJETA_CAIXADAGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXADAGUA)
	comprada = true

static func gorjeta_caxadagua() -> int:
	return GORJETA_CAIXADAGUA if comprada else 0
