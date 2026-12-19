class_name PaninhoDoDoseDoAdego
extends RefCounted

## Fatia 3080: o paninho do dose do adego de flanela velha secava o copo antes da dose cair e a visita que recebeu o copo do paninho do dose brindou com o vidro brilhando e cada visita rendia prata

const PRECO_PANINHODOSE := 8089
const GORJETA_PANINHODOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANINHODOSE)
	comprada = true

static func gorjeta_paninhodose() -> int:
	return GORJETA_PANINHODOSE if comprada else 0
