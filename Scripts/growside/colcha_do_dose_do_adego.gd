class_name ColchaDoDoseDoAdego
extends RefCounted

## Fatia 3085: a colcha do dose do adego de retalhos costurados cobria o banco da rodada da noite e a visita que sentou na colcha do dose ficou até a última dose da casa e cada visita rendia prata

const PRECO_COLCHADOSE := 8104
const GORJETA_COLCHADOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLCHADOSE)
	comprada = true

static func gorjeta_colchadose() -> int:
	return GORJETA_COLCHADOSE if comprada else 0
