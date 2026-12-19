class_name FrascoDeMelDoAdega
extends RefCounted

## Fatia 3494: Frasco de mel, o frasco de mel na adega guardava o mel da colmeia e docia o cha da roda.

const PRECO_MEL := 9157
const GORJETA_MEL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MEL)
	comprada = true

static func gorjeta_mel() -> int:
	return GORJETA_MEL if comprada else 0
