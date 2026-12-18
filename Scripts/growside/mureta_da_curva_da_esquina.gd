class_name MuretaDaCurvaDaEsquina
extends RefCounted

## Fatia 2609: mureta baixinha de concreto onde a rapaziada senta na curva

const PRECO_MURETACURVA := 6676
const GORJETA_MURETACURVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURETACURVA)
	comprada = true

static func gorjeta_muretacurva() -> int:
	return GORJETA_MURETACURVA if comprada else 0
