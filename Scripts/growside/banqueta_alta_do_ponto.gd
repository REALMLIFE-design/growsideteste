class_name BanquetaAltaDoPonto
extends RefCounted

## Fatia 2312: banqueta alta que enxergava a rua toda e cada visita rendia prata

const PRECO_BANQALTA := 5785
const GORJETA_BANQALTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANQALTA)
	comprada = true

static func gorjeta_banqalta() -> int:
	return GORJETA_BANQALTA if comprada else 0
