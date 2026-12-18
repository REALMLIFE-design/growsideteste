class_name DornaDeCachacaDaAdega
extends RefCounted

## Fatia 2170: a dorna de cachaça da adega guardava o destilado da casa na madeira de sempre e cada visita rendia prata

const PRECO_DORNACACH := 5359
const GORJETA_DORNACACH := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DORNACACH)
	comprada = true

static func gorjeta_dornacach() -> int:
	return GORJETA_DORNACACH if comprada else 0
