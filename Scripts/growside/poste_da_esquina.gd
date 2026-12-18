class_name PosteDaEsquina
extends RefCounted

## Fatia 1629: o poste da esquina segurava o fio da luz da calçada e a visita que encostava no poste da esquina marcava o ponto de encontro da rua e cada visita rendia prata

const PRECO_poste := 3736
const GORJETA_poste := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_poste)
	comprada = true

static func gorjeta_poste() -> int:
	return GORJETA_poste if comprada else 0
