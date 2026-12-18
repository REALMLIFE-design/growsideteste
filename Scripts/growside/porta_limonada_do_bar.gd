class_name PortaLimonadaDoBar
extends RefCounted

## Fatia 1348: o porta-limonada de vidro no balcão do bar guardava o refresco do domingo e a visita que servia a própria limonada virava da família da casa e cada visita rendia prata

const PRECO_LIMONADA := 2893
const GORJETA_LIMONADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMONADA)
	comprada = true

static func gorjeta_limonada() -> int:
	return GORJETA_LIMONADA if comprada else 0
