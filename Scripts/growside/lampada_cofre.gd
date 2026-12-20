extends RefCounted
class_name LampadaDoCofre

## Fatia 414: a lampadinha que o Levi cola dentro do cofre pra contar
## a grana sem errar, comprada no celular por R$230: contagem na
## luzinha rende a gorjeta da lampada a cada guardada.

const PRECO_LAMPADA := 230
const GORJETA_CONTAGEM := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LAMPADA):
		return false
	comprada = true
	return true

static func gorjeta_contagem() -> int:
	if comprada:
		return GORJETA_CONTAGEM
	return 0
