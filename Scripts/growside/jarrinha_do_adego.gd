class_name JarrinhaDoAdego
extends RefCounted

## Fatia 2715: a jarrinha de barro do adegão media a dose do licor da casa e a visita que pedia a dose da jarrinha voltava na semana seguinte e cada visita rendia prata

const PRECO_JARRINHA := 6994
const GORJETA_JARRINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JARRINHA)
	comprada = true

static func gorjeta_jarrinha() -> int:
	return GORJETA_JARRINHA if comprada else 0
