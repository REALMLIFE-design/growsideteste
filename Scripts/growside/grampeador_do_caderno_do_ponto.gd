class_name GrampeadorDoCadernoDoPonto
extends RefCounted

## Fatia 2062: o grampeador do caderno do ponto prendeu as notas do mês com o estalo surrado de sempre e a visita que pediu a nota presa pelo grampeador do caderno do ponto e cada visita rendia prata

const PRECO_GRAMPEADORCADERNO := 5035
const GORJETA_GRAMPEADORCADERNO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GRAMPEADORCADERNO)
	comprada = true

static func gorjeta_grampeadorcaderno() -> int:
	return GORJETA_GRAMPEADORCADERNO if comprada else 0
