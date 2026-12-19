class_name BancoDePedraDaEsquina
extends RefCounted

## Fatia 2024: o banco de pedra da esquina esfriou no fim da tarde com a pedra lisa de sempre e a turma que conversou no banco de pedra da esquina e cada visita rendia prata

const PRECO_BANCOPEDRA := 4921
const GORJETA_BANCOPEDRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCOPEDRA)
	comprada = true

static func gorjeta_bancopedra() -> int:
	return GORJETA_BANCOPEDRA if comprada else 0
