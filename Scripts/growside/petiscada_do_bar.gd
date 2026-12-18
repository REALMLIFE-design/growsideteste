class_name PetiscadaDoBar
extends RefCounted

## Fatia 1843: a petiscada do bar juntava a turma na mesa comprida de sexta e o fregues que chamava a petiscada do bar nunca pagava a conta sozinho e cada visita rendia prata

const PRECO_petiscada := 4378
const GORJETA_petiscada := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_petiscada)
	comprada = true

static func gorjeta_petiscada() -> int:
	return GORJETA_petiscada if comprada else 0
