class_name GradeDeJanelaDaEsquina
extends RefCounted

## Fatia 2099: a grade de janela da esquina espiou a rua da calçada com o ferro torcido de sempre e a visita que apoiou o cotovelo na grade de janela da esquina e cada visita rendia prata

const PRECO_GRADEJANELA := 5146
const GORJETA_GRADEJANELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GRADEJANELA)
	comprada = true

static func gorjeta_gradejanela() -> int:
	return GORJETA_GRADEJANELA if comprada else 0
