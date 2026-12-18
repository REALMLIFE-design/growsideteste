class_name PontoDeOnibusDaEsquina
extends RefCounted

## Fatia 1319: o ponto de ônibus com banco de cimento na esquina era o ponto de encontro da vila e a visita que esperava o busão ficava sabendo de tudo que rolava e cada visita rendia prata

const PRECO_ONIBUS := 2806
const GORJETA_ONIBUS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ONIBUS)
	comprada = true

static func gorjeta_onibus() -> int:
	return GORJETA_ONIBUS if comprada else 0
