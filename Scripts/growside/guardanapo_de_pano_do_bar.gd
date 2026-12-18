class_name GuardanapoDePanoDoBar
extends RefCounted

## Fatia 1638: o guardanapo de pano do bar embrulhava a fatia da torta da tarde e a visita que recebia o guardanapo de pano sabia que era freguês da casa e cada visita rendia prata

const PRECO_pano := 3763
const GORJETA_pano := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pano)
	comprada = true

static func gorjeta_pano() -> int:
	return GORJETA_pano if comprada else 0
