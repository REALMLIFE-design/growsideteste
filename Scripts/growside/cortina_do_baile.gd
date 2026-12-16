extends RefCounted
class_name CortinaDoBaile

## Fatia 536: a cortina de tecido brilhante que fecha o fundo
## do salao, comprada por R$466: cada gelada vendida rende
## +R$11 da gorjeta de quem pos na foto da cortina.

const PRECO_CORTINA := 466
const GORJETA_CORTINA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CORTINA):
		return false
	comprada = true
	return true

static func gorjeta_cortina() -> int:
	if comprada:
		return GORJETA_CORTINA
	return 0
