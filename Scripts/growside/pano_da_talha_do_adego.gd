class_name PanoDaTalhaDoAdego
extends RefCounted

## Fatia 2930: o pano da talha do adego de tricô da dona cobria a boca da talha da poeira e a visita que ergueu o pano da talha viu o brilho do vinho dentro e cada visita rendia prata

const PRECO_PANOTALHA := 7639
const GORJETA_PANOTALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANOTALHA)
	comprada = true

static func gorjeta_panotalha() -> int:
	return GORJETA_PANOTALHA if comprada else 0
