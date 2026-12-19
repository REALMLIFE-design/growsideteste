class_name LousaDeGizDoBar
extends RefCounted

## Fatia 1333: a lousa de giz na parede do bar anotava a conta da roda e a visita que riscava o próprio nome na lousa virava parte do grupo e cada visita rendia prata

const PRECO_LOUSA := 2848
const GORJETA_LOUSA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LOUSA)
	comprada = true

static func gorjeta_lousa() -> int:
	return GORJETA_LOUSA if comprada else 0
