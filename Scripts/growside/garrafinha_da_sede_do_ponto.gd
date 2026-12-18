class_name GarrafinhaDaSedeDoPonto
extends RefCounted

## Fatia 3137: a garrafinha da sede do ponto de plástico reciclado circulou a fila no calor da tarde com um gole pra cada um e a visita que bebeu da garrafinha da sede reabasteceu pra fila de trás e cada visita rendia prata

const PRECO_GARRAFINHASEDE := 8260
const GORJETA_GARRAFINHASEDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFINHASEDE)
	comprada = true

static func gorjeta_garrafinhasede() -> int:
	return GORJETA_GARRAFINHASEDE if comprada else 0
