class_name CiscoDaEsquina
extends RefCounted

## Fatia 1864: o cisco da esquina era o apelido do buraco no asfalto que a turma desviava pisando com cuidado e a molecada que pulava o cisco da esquina levava o ponto do ônibus e cada visita rendia prata

const PRECO_cisco := 4441
const GORJETA_cisco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cisco)
	comprada = true

static func gorjeta_cisco() -> int:
	return GORJETA_cisco if comprada else 0
