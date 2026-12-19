class_name TacaDeCafeDaAdega
extends RefCounted

## Fatia 1945: a taça de café da adega aromava o torrado da fazenda no fundo do balcão e o fregues que sorria a taça de café da adega fechava a compra da semana no cheiro e cada visita rendia prata

const PRECO_tacacafe := 4684
const GORJETA_tacacafe := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tacacafe)
	comprada = true

static func gorjeta_tacacafe() -> int:
	return GORJETA_tacacafe if comprada else 0
