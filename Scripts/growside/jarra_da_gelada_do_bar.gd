class_name JarraDaGeladaDoBar
extends RefCounted

## Fatia 2943: a jarra da gelada do bar de vidro ciscado suava na mesa da roda e a visita que serviu da jarra da gelada completou o copo do colega antes do próprio e cada visita rendia prata

const PRECO_JARRAGELADA := 7678
const GORJETA_JARRAGELADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JARRAGELADA)
	comprada = true

static func gorjeta_jarragelada() -> int:
	return GORJETA_JARRAGELADA if comprada else 0
