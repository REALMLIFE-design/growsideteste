class_name CovaDaMandiocaNovaDoQuintal
extends RefCounted

## Fatia 3081: a cova da mandioca nova do quintal ergueu a touceira alta na terra solta do fundo e a visita que arrancou a mandioca nova da cova levou o caldo branco da janta e cada visita rendia prata

const PRECO_COVAMANDIOCANOVA := 8092
const GORJETA_COVAMANDIOCANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAMANDIOCANOVA)
	comprada = true

static func gorjeta_covamandiocanova() -> int:
	return GORJETA_COVAMANDIOCANOVA if comprada else 0
