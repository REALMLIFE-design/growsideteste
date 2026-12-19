class_name TapeteDaBancaDaEsquina
extends RefCounted

## Fatia 2889: o tapete da banca da esquina de saco de juta cobria a mesa do balcao da banca e a visita que apoiava a feira no tapete da banca escolhia a fruta de olho e cada visita rendia prata

const PRECO_TAPETEBANCA := 7516
const GORJETA_TAPETEBANCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAPETEBANCA)
	comprada = true

static func gorjeta_tapetebanca() -> int:
	return GORJETA_TAPETEBANCA if comprada else 0
