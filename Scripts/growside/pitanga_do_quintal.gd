class_name PitangaDoQuintal
extends RefCounted

## Fatia 1836: a pitanga do quintal pintava a cerca de vermelho na virada do mês e a visita que colhia a pitanga do quintal levava o gosto azedo da infância e cada visita rendia prata

const PRECO_pitanga := 4357
const GORJETA_pitanga := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pitanga)
	comprada = true

static func gorjeta_pitanga() -> int:
	return GORJETA_pitanga if comprada else 0
