class_name CaixaDeFosforoDaAdega
extends RefCounted

## Fatia 2010: a caixa de fosforo da adega acendeu o lampião do fundo com o riscar do palito e o fregues que comprou a caixa de fosforo da adega acendeu o fogão da janta e cada visita rendia prata

const PRECO_CAIXAFOSFORO := 4879
const GORJETA_CAIXAFOSFORO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXAFOSFORO)
	comprada = true

static func gorjeta_caixafosforo() -> int:
	return GORJETA_CAIXAFOSFORO if comprada else 0
