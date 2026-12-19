class_name LampiaoDePosteDaEsquina
extends RefCounted

## Fatia 2039: o lampiao de poste da esquina iluminou a prosa da noite com a luz amarelada de sempre e a turma que ficou ate tarde no lampiao de poste da esquina e cada visita rendia prata

const PRECO_LAMPIAOPOSTE := 4966
const GORJETA_LAMPIAOPOSTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAMPIAOPOSTE)
	comprada = true

static func gorjeta_lampiaoposte() -> int:
	return GORJETA_LAMPIAOPOSTE if comprada else 0
