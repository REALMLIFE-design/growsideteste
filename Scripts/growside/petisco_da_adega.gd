class_name PetiscoDaAdega
extends RefCounted

## Fatia 1755: o petisco da adega chegava junto da primeira rodada no balcão e o fregues que provava o petisco da adega pedia outra rodada na hora e cada visita rendia prata

const PRECO_petisco := 4114
const GORJETA_petisco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_petisco)
	comprada = true

static func gorjeta_petisco() -> int:
	return GORJETA_petisco if comprada else 0
