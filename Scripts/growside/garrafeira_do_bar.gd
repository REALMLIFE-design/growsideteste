class_name GarrafeiraDoBar
extends RefCounted

## Fatia 2418: A garrafeira de tijolinhos a vista, onde as garrafas de guarda dormem na penumbra e o dono so abre quando a ocasiao merece.

const PRECO_garrafeira := 6103
const GORJETA_garrafeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_garrafeira)
	comprada = true

static func gorjeta_garrafeira() -> int:
	return GORJETA_garrafeira if comprada else 0
