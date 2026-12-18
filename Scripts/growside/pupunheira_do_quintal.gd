class_name PupunheiraDoQuintal
extends RefCounted

## Fatia 1586: a pupunheira do quintal dava o cacho do cozido de segunda e a visita que descascava a pupunha levava o panelão pro almoço da rua e cada visita rendia prata

const PRECO_pupunha := 3607
const GORJETA_pupunha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pupunha)
	comprada = true

static func gorjeta_pupunha() -> int:
	return GORJETA_pupunha if comprada else 0
