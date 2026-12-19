class_name PortaroloDePapelDoBar
extends RefCounted

## Fatia 3432: Portarolo de papel, o portarolo de papel no bar guardava guardanapo limpo para a mesa da roda.

const PRECO_PORTAROLO := 9095
const GORJETA_PORTAROLO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTAROLO)
	comprada = true

static func gorjeta_portarolo() -> int:
	return GORJETA_PORTAROLO if comprada else 0
