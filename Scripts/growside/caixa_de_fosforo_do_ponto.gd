class_name CaixaDeFósforoDoPonto
extends RefCounted

## Fatia 1502: a caixa de fósforo gigante no balcão do ponto vendia o palito da semana e a visita que comprava a caixa acendia o fogão do almoço com o fósforo do ponto e cada visita rendia prata

const PRECO_caixafosforo := 3355
const GORJETA_caixafosforo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixafosforo)
	comprada = true

static func gorjeta_caixafosforo() -> int:
	return GORJETA_caixafosforo if comprada else 0
