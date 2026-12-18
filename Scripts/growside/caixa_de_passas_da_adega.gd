class_name CaixaDePassasDaAdega
extends RefCounted

## Fatia 2100: a caixa de passas da adega adoçou a sobremesa do fregues com a uva murcha de sempre e o fregues que beliscou a caixa de passas da adega e cada visita rendia prata

const PRECO_CAIXAPASSAS := 5149
const GORJETA_CAIXAPASSAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXAPASSAS)
	comprada = true

static func gorjeta_caixapassas() -> int:
	return GORJETA_CAIXAPASSAS if comprada else 0
