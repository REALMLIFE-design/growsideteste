extends RefCounted
class_name MangabaDaSede

## Fatia 855: cada visita rende +R$11
## a mangaba amarela que a sede guardava no pote pra quem chegasse com a garganta seca

const PRECO_MANGABA := 1423
const GORJETA_MANGABA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MANGABA):
		return false
	comprada = true
	return true

static func gorjeta_mangaba() -> int:
	if comprada:
		return GORJETA_MANGABA
	return 0
