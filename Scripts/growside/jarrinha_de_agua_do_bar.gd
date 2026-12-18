class_name JarrinhaDeAguaDoBar
extends RefCounted

## Fatia 2843: a jarrinha de agua do bar servia o copo d agua de cortesia na mesa e a visita que pedia a jarrinha de agua ficava mais meia hora de prosa na mesa e cada visita rendia prata

const PRECO_JARRINHA := 7378
const GORJETA_JARRINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JARRINHA)
	comprada = true

static func gorjeta_jarrinha() -> int:
	return GORJETA_JARRINHA if comprada else 0
