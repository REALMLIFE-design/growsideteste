class_name VelaDeCeraDoAdega
extends RefCounted

## Fatia 3446: Vela de cera, a vela de cera na adega iluminava o cantinho frio e alongava a roda ate tarde.

const PRECO_VELACERA := 9109
const GORJETA_VELACERA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VELACERA)
	comprada = true

static func gorjeta_velacera() -> int:
	return GORJETA_VELACERA if comprada else 0
