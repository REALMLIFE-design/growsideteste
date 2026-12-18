class_name VaralDoQuintalDoLado
extends RefCounted

## Fatia 1891: o varal do quintal do lado estendia a roupa do vizinho pela corda do muro e a visita que estendia no varal do quintal do lado aproveitava o sol da manhã pra conversar e cada visita rendia prata

const PRECO_varallado := 4522
const GORJETA_varallado := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_varallado)
	comprada = true

static func gorjeta_varallado() -> int:
	return GORJETA_varallado if comprada else 0
