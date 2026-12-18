class_name GuaranaDoBar
extends RefCounted

## Fatia 1793: o guaraná do bar estourava o bib no balcão da tarde e a molecada que pedia o guaraná do bar voltava da escola com a turma toda e cada visita rendia prata

const PRECO_guarana := 4228
const GORJETA_guarana := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_guarana)
	comprada = true

static func gorjeta_guarana() -> int:
	return GORJETA_guarana if comprada else 0
