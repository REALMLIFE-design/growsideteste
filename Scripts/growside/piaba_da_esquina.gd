class_name PiabaDaEsquina
extends RefCounted

## Fatia 1894: a piaba da esquina nadava no balde da água da bica que a turma trocava na tarde e a molecada que pescava a piaba da esquina voltava com o anzol emprestado do avô e cada visita rendia prata

const PRECO_piaba := 4531
const GORJETA_piaba := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_piaba)
	comprada = true

static func gorjeta_piaba() -> int:
	return GORJETA_piaba if comprada else 0
