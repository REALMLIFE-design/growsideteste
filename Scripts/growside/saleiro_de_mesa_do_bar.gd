class_name SaleiroDeMesaDoBar
extends RefCounted

## Fatia 2113: o saleiro de mesa do bar temperou o petisco da rodada com a tampa folhada de sempre e o fregues que sacudiu o saleiro de mesa do bar e cada visita rendia prata

const PRECO_SALEROMESA := 5188
const GORJETA_SALEROMESA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SALEROMESA)
	comprada = true

static func gorjeta_saleromesa() -> int:
	return GORJETA_SALEROMESA if comprada else 0
