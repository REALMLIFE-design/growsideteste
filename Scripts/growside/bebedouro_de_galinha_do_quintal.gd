class_name BebedouroDeGalinhaDoQuintal
extends RefCounted

## Fatia 1886: o bebedouro de galinha do quintal juntava a água limpa da torneira do fundo e a galinha que bebia no bebedouro de galinha do quintal acordava o terreiro de manhã e cada visita rendia prata

const PRECO_bebedouro := 4507
const GORJETA_bebedouro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bebedouro)
	comprada = true

static func gorjeta_bebedouro() -> int:
	return GORJETA_bebedouro if comprada else 0
