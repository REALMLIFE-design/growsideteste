class_name MuroDaEsquina
extends RefCounted

## Fatia 1714: o muro da esquina guardava o recado pintado da turma e a visita que lia o muro da esquina ficava por dentro das novidades da rua e cada visita rendia prata

const PRECO_muro := 3991
const GORJETA_muro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_muro)
	comprada = true

static func gorjeta_muro() -> int:
	return GORJETA_muro if comprada else 0
