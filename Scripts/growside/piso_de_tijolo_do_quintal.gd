class_name PisoDeTijoloDoQuintal
extends RefCounted

## Fatia 1596: o piso de tijolo do quintal secava a roupa do varal no chão quente e a visita que andava descalço no tijolo sentia o calor da casa e cada visita rendia prata

const PRECO_tijolo := 3637
const GORJETA_tijolo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tijolo)
	comprada = true

static func gorjeta_tijolo() -> int:
	return GORJETA_tijolo if comprada else 0
