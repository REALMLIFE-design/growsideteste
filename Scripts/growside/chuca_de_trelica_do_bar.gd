class_name ChucaDeTrelicaDoBar
extends RefCounted

## Fatia 1908: a chuca de treliça do bar mantinha o copo gelado na água corrente da pia e o fregues que bebia do copo da chuca de treliça do bar elogiava o gelo que não faltava e cada visita rendia prata

const PRECO_chucatrelica := 4573
const GORJETA_chucatrelica := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chucatrelica)
	comprada = true

static func gorjeta_chucatrelica() -> int:
	return GORJETA_chucatrelica if comprada else 0
