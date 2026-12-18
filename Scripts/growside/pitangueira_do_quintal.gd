class_name PitangueiraDoQuintal
extends RefCounted

## Fatia 1851: a pitangueira do quintal nascia no canto da cerca cheia de frutinhas e a visita que apanhava da pitangueira do quintal comia direto do galho e cada visita rendia prata

const PRECO_pitangueira := 4402
const GORJETA_pitangueira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pitangueira)
	comprada = true

static func gorjeta_pitangueira() -> int:
	return GORJETA_pitangueira if comprada else 0
