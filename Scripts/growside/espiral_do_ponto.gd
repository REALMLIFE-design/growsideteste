class_name EspiralDoPonto
extends RefCounted

## Fatia 1287: o espiral verde pendurado no alpendre do ponto espantava o mosquito da tarde e a visita ficava na mesa de fora sem se coçar e cada visita rendia prata

const PRECO_ESPIRAL := 2710
const GORJETA_ESPIRAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPIRAL)
	comprada = true

static func gorjeta_espiral() -> int:
	return GORJETA_ESPIRAL if comprada else 0
