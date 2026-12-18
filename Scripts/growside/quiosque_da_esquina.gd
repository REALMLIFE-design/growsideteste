class_name QuiosqueDaEsquina
extends RefCounted

## Fatia 1454: o quiosque de palha na esquina vendia o coco da tarde e a visita que parava no quiosque tomava a água de coco com o canudo do trapiche e cada visita rendia prata

const PRECO_quiosque := 3211
const GORJETA_quiosque := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_quiosque)
	comprada = true

static func gorjeta_quiosque() -> int:
	return GORJETA_quiosque if comprada else 0
