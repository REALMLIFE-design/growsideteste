class_name CaixaDeFosforoDaEsquina
extends RefCounted

## Fatia 2084: a caixa de fosforo da esquina acendeu o cigarro da pausa com o raspador cego de sempre e a visita que pediu fogo na caixa de fosforo da esquina e cada visita rendia prata

const PRECO_CAIXAFOSFORO := 5101
const GORJETA_CAIXAFOSFORO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXAFOSFORO)
	comprada = true

static func gorjeta_caixafosforo() -> int:
	return GORJETA_CAIXAFOSFORO if comprada else 0
